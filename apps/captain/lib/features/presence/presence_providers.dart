import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

import '../home/captain_status_provider.dart';
import 'android_presence_service.dart';
import 'ios_presence_service.dart';
import 'presence_health.dart';
import 'presence_reconciliation.dart';
import 'presence_permissions.dart';
import 'presence_service.dart';

final presencePermissionGateProvider =
    Provider<PresencePermissionGate>((ref) => PresencePermissionGate());

final presencePermissionsProvider =
    FutureProvider<PresencePermissions>((ref) async {
  final auth = ref.watch(authStateProvider);
  return ref.read(presencePermissionGateProvider).read(auth);
});

final presenceServiceProvider = Provider<PresenceService>((ref) {
  if (!kIsWeb && Platform.isAndroid) return AndroidPresenceService();

  final api = ref.read(captainApiProvider);
  final location = LocationService();

  final service = IosPresenceService(
    positions: () => location.stream(background: true).map(
          (position) => LocationPoint(
            lat: position.latitude,
            lng: position.longitude,
            heading: position.heading,
            speed: position.speed,
            accuracy: position.accuracy,
            recordedAt: position.timestamp.toUtc(),
          ),
        ),
    push: (points, tripId) => api.pushLocation(points: points, tripId: tripId),
  );

  ref.onDispose(service.dispose);
  return service;
});

class PresenceStatusNotifier extends AsyncNotifier<PresenceStatus> {
  StreamSubscription<PresenceEvent>? _events;
  DateTime? _startedAt;

  DateTime? get startedAt => _startedAt;

  @override
  Future<PresenceStatus> build() async {
    final service = ref.read(presenceServiceProvider);

    _events = service.events.listen(_onEvent);
    ref.onDispose(() => _events?.cancel());

    return service.status();
  }

  Future<void> _onEvent(PresenceEvent event) async {
    if (!ref.mounted) return;

    switch (event.type) {
      case PresenceEventType.started:
        _startedAt = event.at;

      case PresenceEventType.authLost:
        ref.read(authEventsProvider).sessionExpired();

      case PresenceEventType.forcedOffline:
        await ref.read(captainStatusProvider.notifier).refresh();

      case PresenceEventType.stopped:
        if (event.errorCode == 'user') {
          await ref.read(captainStatusProvider.notifier).refresh();
        }

      case PresenceEventType.sent:
      case PresenceEventType.error:
      case PresenceEventType.unknown:
        break;
    }

    await refresh();
  }

  Future<void> refresh() async {
    if (!ref.mounted) return;
    final next = await AsyncValue.guard(
      () => ref.read(presenceServiceProvider).status(),
    );
    if (ref.mounted) state = next;
  }
}

final presenceStatusProvider =
    AsyncNotifierProvider<PresenceStatusNotifier, PresenceStatus>(
  PresenceStatusNotifier.new,
);

final _healthTickProvider = StreamProvider<int>((ref) {
  return Stream<int>.periodic(const Duration(seconds: 5), (tick) => tick);
});

final heartbeatHealthProvider = Provider<HeartbeatHealth>((ref) {
  ref.watch(_healthTickProvider);
  final status = ref.watch(presenceStatusProvider).value;
  if (status == null) return HeartbeatHealth.stopped;

  return PresenceHealth.evaluate(
    running: status.running,
    inTrip: status.tripId != null,
    lastSuccessAt: status.lastSentAt,
    startedAt: ref.read(presenceStatusProvider.notifier).startedAt,
    now: ref.read(serverClockProvider).now(),
  );
});

final presenceReconciliationProvider = Provider<PresenceAction>((ref) {
  final server = ref.watch(captainStatusProvider).value;
  final service = ref.watch(presenceStatusProvider).value;
  if (server == null || service == null) return PresenceAction.none;

  return PresenceReconciliation.decide(
    serviceRunning: service.running,
    serverMode: server.mode,
    permissionsReady:
        ref.watch(presencePermissionsProvider).value?.isReady ?? false,
    serviceTripId: service.tripId,
    serverTripId: server.currentTripId,
  );
});
