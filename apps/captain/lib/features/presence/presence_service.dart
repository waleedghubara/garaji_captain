import 'package:garaji_core/garaji_core.dart';

class PresenceConfig {
  const PresenceConfig({
    required this.token,
    required this.baseUrl,
    required this.mode,
    this.tripId,
    this.idleIntervalSeconds = 15,
    this.idleDistanceMeters = 100,
    this.tripIntervalSeconds = 5,
  });

  final String token;
  final String baseUrl;

  final String mode;

  final int? tripId;

  final int idleIntervalSeconds;
  final double idleDistanceMeters;
  final int tripIntervalSeconds;

  BatcherThresholds get thresholds => BatcherThresholds(
        idleInterval: Duration(seconds: idleIntervalSeconds),
        idleDistanceMeters: idleDistanceMeters,
        tripInterval: Duration(seconds: tripIntervalSeconds),
      );
}

class PresenceStatus {
  const PresenceStatus({
    required this.running,
    this.mode,
    this.tripId,
    this.lastSentAt,
    this.lastError,
    this.queued = 0,
  });

  const PresenceStatus.stopped()
      : running = false,
        mode = null,
        tripId = null,
        lastSentAt = null,
        lastError = null,
        queued = 0;

  final bool running;
  final String? mode;
  final int? tripId;
  final DateTime? lastSentAt;
  final String? lastError;

  final int queued;
}

enum PresenceEventType {
  started,
  sent,
  error,

  authLost,

  forcedOffline,

  stopped,
  unknown;

  static PresenceEventType parse(String? raw) => switch (raw) {
        'started' => started,
        'sent' => sent,
        'error' => error,
        'auth_lost' => authLost,
        'forced_offline' => forcedOffline,
        'stopped' => stopped,
        _ => unknown,
      };
}

class PresenceEvent {
  const PresenceEvent({
    required this.type,
    required this.at,
    this.errorCode,
    this.httpStatus,
    this.mode,
  });

  final PresenceEventType type;
  final DateTime at;
  final String? errorCode;
  final int? httpStatus;
  final String? mode;

  static PresenceEvent fromMap(Map<Object?, Object?> raw) => PresenceEvent(
        type: PresenceEventType.parse(raw['type'] as String?),
        at: raw['at'] is int
            ? DateTime.fromMillisecondsSinceEpoch(raw['at']! as int, isUtc: true)
            : DateTime.now().toUtc(),
        errorCode: raw['error_code'] as String?,
        httpStatus: (raw['http_status'] as num?)?.toInt(),
        mode: raw['mode'] as String?,
      );
}

abstract class PresenceService {
  Future<void> start(PresenceConfig config);
  Future<void> stop();
  Future<void> updateTrip(int? tripId);
  Future<PresenceStatus> status();
  Stream<PresenceEvent> get events;
  Future<void> dispose();
}
