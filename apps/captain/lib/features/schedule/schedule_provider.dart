import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

class ScheduleNotifier extends AsyncNotifier<List<Ride>> {
  StreamSubscription<PushEvent>? _push;

  @override
  Future<List<Ride>> build() async {
    _push = ref
        .read(pushBusProvider)
        .of<RideUpdateEvent>()
        .listen((_) => unawaited(refresh()));
    ref.onDispose(() => _push?.cancel());

    return ref.read(captainApiProvider).schedule();
  }

  Future<String?> refresh() async {
    final previous = state.value;
    try {
      final next = await ref.read(captainApiProvider).schedule();
      if (!ref.mounted) return null;
      state = AsyncValue.data(next);
      return null;
    } catch (error, stack) {
      if (!ref.mounted) return null;
      if (previous == null) state = AsyncValue.error(error, stack);
      return ErrorView.messageFor(error);
    }
  }
}

final scheduleProvider = AsyncNotifierProvider<ScheduleNotifier, List<Ride>>(
  ScheduleNotifier.new,
);
