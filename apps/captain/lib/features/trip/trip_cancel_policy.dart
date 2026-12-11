import 'package:garaji_core/garaji_core.dart';

class TripCancelPolicy {
  const TripCancelPolicy._();

  static const Set<RideStatus> beyondArrived = {
    RideStatus.onboard,
    RideStatus.inProgress,
    RideStatus.completed,
  };

  static bool canCancel(CaptainTrip trip, [CancelRules rules = CancelRules.defaults]) {
    if (trip.status != TripStatus.open && trip.status != TripStatus.departed) return false;
    final kind = trip.isSeatTrip ? CancelKind.seats : CancelKind.fullCar;
    return trip.rides.every(
      (entry) => entry.isFinished || rules.allows(kind, CancelActor.captain, entry.status.value),
    );
  }

  static String? blockedReason(CaptainTrip trip, [CancelRules rules = CancelRules.defaults]) {
    if (canCancel(trip, rules)) return null;

    if (trip.rides.any((entry) => beyondArrived.contains(entry.status))) {
      return 'لا يمكن الإلغاء بعد صعود الراكب — تواصل مع الدعم';
    }

    if (trip.status == TripStatus.open || trip.status == TripStatus.departed) {
      return 'الإدارة لا تسمح بالإلغاء في هذه المرحلة — تواصل مع الدعم';
    }

    return 'لا يمكن إلغاء الرحلة في هذه المرحلة';
  }

  static String? externalExitMessage(CaptainTrip trip) {
    if (trip.status != TripStatus.cancelled) return null;

    final byRider =
        trip.rides.any((entry) => entry.status == RideStatus.cancelledByRider);
    if (byRider) return 'قام الراكب بإلغاء الرحلة';

    final byAdmin =
        trip.rides.any((entry) => entry.status == RideStatus.cancelledByAdmin);
    if (byAdmin) return 'ألغت الإدارة هذه الرحلة';

    return 'أُلغيت هذه الرحلة';
  }
}
