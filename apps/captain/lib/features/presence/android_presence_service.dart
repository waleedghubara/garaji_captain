import 'package:flutter/services.dart';

import 'presence_service.dart';

class AndroidPresenceService implements PresenceService {
  AndroidPresenceService({
    MethodChannel? methods,
    EventChannel? events,
  })  : _methods = methods ?? const MethodChannel('garaji/presence'),
        _events = events ?? const EventChannel('garaji/presence/events');

  final MethodChannel _methods;
  final EventChannel _events;

  Stream<PresenceEvent>? _stream;

  @override
  Future<void> start(PresenceConfig config) => _methods.invokeMethod<void>(
        'start',
        <String, Object?>{
          'token': config.token,
          'baseUrl': config.baseUrl,
          'mode': config.mode,
          'tripId': config.tripId,
        },
      );

  @override
  Future<void> stop() => _methods.invokeMethod<void>('stop');

  @override
  Future<void> updateTrip(int? tripId) => _methods.invokeMethod<void>(
        'updateTrip',
        <String, Object?>{'tripId': tripId},
      );

  @override
  Future<PresenceStatus> status() async {
    final raw = await _methods.invokeMapMethod<String, Object?>('status');
    if (raw == null) return const PresenceStatus.stopped();

    final sentAt = (raw['lastSentAt'] as num?)?.toInt();
    return PresenceStatus(
      running: (raw['running'] as bool?) ?? false,
      mode: raw['mode'] as String?,
      tripId: (raw['tripId'] as num?)?.toInt(),
      lastSentAt: sentAt == null
          ? null
          : DateTime.fromMillisecondsSinceEpoch(sentAt, isUtc: true),
      lastError: raw['lastError'] as String?,
      queued: (raw['queued'] as num?)?.toInt() ?? 0,
    );
  }

  @override
  Stream<PresenceEvent> get events => _stream ??= _events
      .receiveBroadcastStream()
      .map((raw) => PresenceEvent.fromMap(raw as Map<Object?, Object?>));

  @override
  Future<void> dispose() async {}
}
