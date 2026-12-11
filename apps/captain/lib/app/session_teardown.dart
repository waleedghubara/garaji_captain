import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:garaji_core/garaji_core.dart';

import '../features/chat/chat_seen_store.dart';
import '../features/presence/presence_providers.dart';
import '../features/stats/stats_provider.dart';
import '../push/pending_offer_store.dart';

typedef OpenPendingOffers = Future<PendingOfferStore> Function();
typedef OpenChatSeen = Future<ChatSeenStore> Function();

final pendingOfferStoreOpenerProvider =
    Provider<OpenPendingOffers>((ref) => PendingOfferStore.open);

final chatSeenStoreOpenerProvider =
    Provider<OpenChatSeen>((ref) => ChatSeenStore.open);

final sessionEndedNoticeProvider = Provider<String?>((ref) => null);

final sessionGenerationProvider = Provider<int>((ref) => 0);

class SessionScope extends StatefulWidget {
  const SessionScope({required this.overrides, required this.child, super.key});

  final List<Override> overrides;
  final Widget child;

  @override
  State<SessionScope> createState() => _SessionScopeState();
}

class _SessionScopeState extends State<SessionScope> {
  int _generation = 0;
  String? _notice;

  @override
  Widget build(BuildContext context) {
    return ProviderScope(
      key: ValueKey(_generation),
      overrides: [
        ...widget.overrides,
        sessionEndedNoticeProvider.overrideWithValue(_notice),
        sessionGenerationProvider.overrideWithValue(_generation),
      ],
      child: SessionTeardown(
        onSessionEnded: (reason) {
          if (!mounted) return;
          setState(() {
            _generation++;
            _notice = reason;
          });
        },
        child: widget.child,
      ),
    );
  }
}

class SessionTeardown extends ConsumerStatefulWidget {
  const SessionTeardown({
    required this.child,
    required this.onSessionEnded,
    super.key,
  });

  final Widget child;

  final void Function(String? reasonAr) onSessionEnded;

  @override
  ConsumerState<SessionTeardown> createState() => _SessionTeardownState();
}

class _SessionTeardownState extends ConsumerState<SessionTeardown> {
  bool _tearingDown = false;

  @override
  Widget build(BuildContext context) {
    ref.listen(authStateProvider, (previous, next) {
      final wasIn = previous?.isAuthenticated ?? false;
      if (wasIn && !next.isAuthenticated) unawaited(_tearDown(next));
    });
    return widget.child;
  }

  Future<void> _tearDown(AuthState next) async {
    if (_tearingDown) return;
    _tearingDown = true;

    try {
      await ref.read(presenceServiceProvider).stop();
    } catch (_) {
    }

    try {
      final store = await ref.read(pendingOfferStoreOpenerProvider)();
      await store.clear();
    } catch (_) {
    }

    try {
      final seen = await ref.read(chatSeenStoreOpenerProvider)();
      await seen.clearAll();
    } catch (_) {
    }

    try {
      final cache = await ref.read(statsCacheOpenerProvider)();
      await cache.clearAll();
    } catch (_) {
    }

    if (!mounted) return;

    widget.onSessionEnded(next is AuthSignedOut ? next.reason : null);
  }
}
