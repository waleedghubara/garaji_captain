enum HeartbeatHealth {
  healthy,

  reconnecting,

  stopped,
}

class PresenceHealth {
  const PresenceHealth._();

  static const Duration idleGrace = Duration(seconds: 45);

  static const Duration tripGrace = Duration(seconds: 20);

  static Duration graceFor({required bool inTrip}) =>
      inTrip ? tripGrace : idleGrace;

  static HeartbeatHealth evaluate({
    required bool running,
    required bool inTrip,
    required DateTime now,
    DateTime? lastSuccessAt,
    DateTime? startedAt,
  }) {
    if (!running) return HeartbeatHealth.stopped;

    final reference = lastSuccessAt ?? startedAt;
    if (reference == null) return HeartbeatHealth.healthy;

    return now.difference(reference) > graceFor(inTrip: inTrip)
        ? HeartbeatHealth.reconnecting
        : HeartbeatHealth.healthy;
  }
}
