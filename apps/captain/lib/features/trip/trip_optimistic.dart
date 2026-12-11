import 'package:garaji_core/garaji_core.dart';

class TripOptimistic {
  const TripOptimistic._();

  static const Map<String, RideStatus> wireToStatus = {
    'heading_to': RideStatus.headingTo,
    'arrived': RideStatus.arrived,
    'onboard': RideStatus.onboard,
    'no_show': RideStatus.noShow,
    'dropped': RideStatus.completed,
  };

  static CaptainTrip applyRideStatus(
    CaptainTrip trip,
    int rideId,
    String wireStatus,
  ) {
    final next = wireToStatus[wireStatus];
    if (next == null) return trip;

    return trip.copyWith(
      rides: [
        for (final entry in trip.rides)
          if (entry.rideId == rideId) _withStatus(entry, next) else entry,
      ],
    );
  }

  static CaptainTrip applyDepart(CaptainTrip trip) =>
      trip.copyWith(status: TripStatus.departed);

  static CaptainTrip applyStart(CaptainTrip trip) => trip.copyWith(
        status: TripStatus.inProgress,
        rides: [
          for (final entry in trip.rides)
            if (entry.status == RideStatus.onboard)
              _withStatus(entry, RideStatus.inProgress)
            else
              entry,
        ],
      );

  static CaptainTrip applyComplete(CaptainTrip trip) => trip.copyWith(
        status: TripStatus.completed,
        rides: [
          for (final entry in trip.rides)
            if (entry.isFinished)
              entry
            else
              _withStatus(entry, RideStatus.completed),
        ],
      );

  static TripRide _withStatus(TripRide entry, RideStatus status) =>
      entry.copyWith(
        status: status,
        ride: entry.ride.copyWith(status: status),
      );
}
