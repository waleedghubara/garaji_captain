import 'package:garaji_core/garaji_core.dart';

enum PresenceAction {
  none,

  start,

  showLostCard,

  stop,

  syncTrip,
}

class PresenceReconciliation {
  const PresenceReconciliation._();

  static PresenceAction decide({
    required bool serviceRunning,
    required CaptainMode serverMode,
    required bool permissionsReady,
    int? serviceTripId,
    int? serverTripId,
  }) {
    final serverOnline = serverMode.isOnline;

    if (serverOnline && !serviceRunning) {
      return permissionsReady ? PresenceAction.start : PresenceAction.showLostCard;
    }

    if (!serverOnline && serviceRunning) return PresenceAction.stop;

    if (serverOnline && serviceRunning && serviceTripId != serverTripId) {
      return PresenceAction.syncTrip;
    }

    return PresenceAction.none;
  }
}
