import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

import '../home/captain_status_provider.dart';
import '../mail/mail_offer_inbox.dart';
import '../offers/offer_inbox_provider.dart';
import 'presence_providers.dart';
import 'presence_reconciliation.dart';
import 'presence_service.dart';

class PresenceLifecycle extends ConsumerStatefulWidget {
  const PresenceLifecycle({required this.child, super.key});

  final Widget child;

  @override
  ConsumerState<PresenceLifecycle> createState() => _PresenceLifecycleState();
}

class _PresenceLifecycleState extends ConsumerState<PresenceLifecycle>
    with WidgetsBindingObserver {
  PresenceAction? _lastReconciled;

  Future<void> _chain = Future<void>.value();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  // ignore: avoid_renaming_method_parameters
  void didChangeAppLifecycleState(AppLifecycleState lifecycle) {
    if (lifecycle == AppLifecycleState.resumed) {
      _lastReconciled = null;
      unawaited(ref.read(presenceStatusProvider.notifier).refresh());
      unawaited(ref.read(captainStatusProvider.notifier).refresh());
      unawaited(ref.refresh(presencePermissionsProvider.future));
      unawaited(ref.read(offerInboxProvider.notifier).refresh());
      unawaited(ref.read(mailOfferProvider.notifier).refresh());
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(authStateProvider, (previous, next) {
      if (!next.isAuthenticated) _enqueue(() => _stopEverything());
    });

    ref.listen(captainStatusProvider, (previous, next) {
      final status = next.value;
      if (status == null) return;
      _enqueue(() => _sync(status));
    });

    ref.listen(presenceReconciliationProvider, (previous, next) {
      if (next == PresenceAction.none || next == _lastReconciled) return;
      _lastReconciled = next;
      _enqueue(() => _reconcile(next));
    });

    return widget.child;
  }

  void _enqueue(Future<void> Function() work) {
    _chain = _chain.then((_) async {
      if (!mounted) return;
      try {
        await work();
      } catch (_) {
      }
    });
  }

  Future<void> _stopEverything() async {
    await ref.read(presenceServiceProvider).stop();
    _lastReconciled = null;
  }

  Future<void> _sync(CaptainStatus server) async {
    final service = ref.read(presenceServiceProvider);
    final current = await service.status();

    if (!server.isOnline) {
      if (current.running) await service.stop();
      return;
    }

    if (!current.running) {
      await _startFor(server);
      return;
    }

    if (current.tripId != server.currentTripId) {
      await service.updateTrip(server.currentTripId);
    }
  }

  Future<void> _startFor(CaptainStatus server) async {
    final token = ref.read(garajiCoreProvider).tokenStorage.cachedToken;
    if (token == null || token.isEmpty) return;

    final config = ref.read(appConfigProvider);
    await ref.read(presenceServiceProvider).start(
          PresenceConfig(
            token: token,
            baseUrl: ref.read(appEnvironmentProvider).apiBaseUrl,
            mode: server.mode.value,
            tripId: server.currentTripId,
            idleIntervalSeconds:
                config.settingInt('location.idle_interval_seconds', 15),
            idleDistanceMeters:
                config.settingDouble('location.idle_distance_m', 100),
            tripIntervalSeconds:
                config.settingInt('location.trip_interval_seconds', 5),
          ),
        );
    await ref.read(presenceStatusProvider.notifier).refresh();
  }

  Future<void> _reconcile(PresenceAction action) async {
    final server = ref.read(captainStatusProvider).value;
    if (server == null) return;

    switch (action) {
      case PresenceAction.start:
        await _startFor(server);
      case PresenceAction.stop:
        await ref.read(presenceServiceProvider).stop();
      case PresenceAction.syncTrip:
        await ref.read(presenceServiceProvider).updateTrip(server.currentTripId);
      case PresenceAction.showLostCard:
      case PresenceAction.none:
        break;
    }

    await ref.read(presenceStatusProvider.notifier).refresh();
  }
}
