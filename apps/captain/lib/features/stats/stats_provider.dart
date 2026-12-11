import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

import 'stats_cache.dart';
import 'stats_policy.dart';

class StatsSnapshot {
  const StatsSnapshot({
    required this.stats,
    required this.fetchedAt,
    required this.fromCache,
  });

  final CaptainStats stats;
  final DateTime fetchedAt;

  final bool fromCache;
}

typedef OpenStatsCache = Future<StatsCache> Function();

final statsCacheOpenerProvider =
    Provider<OpenStatsCache>((ref) => StatsCache.open);

final statsCacheProvider =
    FutureProvider<StatsCache>((ref) => ref.watch(statsCacheOpenerProvider)());

class StatsNotifier extends AsyncNotifier<StatsSnapshot> {
  StatsNotifier(this.period);

  final StatsPeriod period;
  StreamSubscription<PushEvent>? _push;

  @override
  Future<StatsSnapshot> build() async {
    _push = ref
        .read(pushBusProvider)
        .of<WalletUpdateEvent>()
        .listen((_) => unawaited(refresh()));
    ref.onDispose(() => _push?.cancel());

    final cache = await ref.read(statsCacheProvider.future);
    try {
      final stats = await ref.read(captainApiProvider).stats(period: period.value);
      final now = DateTime.now();
      await cache.write(period, stats, now: now);
      return StatsSnapshot(stats: stats, fetchedAt: now, fromCache: false);
    } catch (error) {
      final cached = cache.read(period);
      if (cached == null) rethrow;
      return StatsSnapshot(
        stats: cached.stats,
        fetchedAt: cached.savedAt,
        fromCache: true,
      );
    }
  }

  Future<String?> refresh() async {
    try {
      final stats = await ref.read(captainApiProvider).stats(period: period.value);
      if (!ref.mounted) return null;
      final now = DateTime.now();
      state = AsyncValue.data(
        StatsSnapshot(stats: stats, fetchedAt: now, fromCache: false),
      );
      final cache = await ref.read(statsCacheProvider.future);
      await cache.write(period, stats, now: now);
      return null;
    } catch (error, stack) {
      if (!ref.mounted) return null;
      if (!state.hasValue) state = AsyncValue.error(error, stack);
      return ErrorView.messageFor(error);
    }
  }
}

final statsProvider =
    AsyncNotifierProvider.family<StatsNotifier, StatsSnapshot, StatsPeriod>(
  StatsNotifier.new,
);
