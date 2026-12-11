import 'package:flutter/material.dart';
import 'package:garaji_core/garaji_core.dart';

enum TripsFilter {
  all(null, 'الكل'),
  completed('completed', 'مكتملة'),
  cancelled('cancelled', 'ملغاة');

  const TripsFilter(this.statusParam, this.labelAr);

  final String? statusParam;
  final String labelAr;
}

class TripMoney {
  const TripMoney({
    required this.gross,
    required this.commission,
    required this.riders,
  });

  final int gross;
  final int commission;

  final int riders;

  int get net => gross - commission;
}

class TripHistoryPolicy {
  const TripHistoryPolicy._();

  static bool counts(TripRide entry) =>
      !entry.status.isCancelled && entry.status != RideStatus.noShow;

  static TripMoney money(CaptainTrip trip) {
    var gross = 0;
    var commission = 0;
    var riders = 0;
    for (final entry in trip.rides.where(counts)) {
      gross += entry.ride.priceTotal;
      commission += entry.ride.commissionAmount;
      riders++;
    }
    return TripMoney(gross: gross, commission: commission, riders: riders);
  }

  static DateTime? when(CaptainTrip trip) =>
      trip.completedAt ??
      trip.startedAt ??
      trip.departedAt ??
      trip.scheduledAt ??
      _latestRideMoment(trip);

  static DateTime? _latestRideMoment(CaptainTrip trip) {
    DateTime? latest;
    for (final entry in trip.rides) {
      final ride = entry.ride;
      for (final moment in [ride.cancelledAt, ride.acceptedAt, ride.createdAt]) {
        if (moment != null && (latest == null || moment.isAfter(latest))) {
          latest = moment;
        }
      }
    }
    return latest;
  }

  static String routeLabel(CaptainTrip trip) {
    final from = trip.fromGovernorate?.nameAr ?? '';
    final to = trip.toGovernorate?.nameAr ?? '';
    return from.isEmpty || to.isEmpty ? '—' : '$from ← $to';
  }

  static String modeLabel(CaptainTrip trip) => trip.isSeatTrip
      ? 'مقاعد (${trip.seatsTaken}/${trip.seatsTotal ?? '—'})'
      : 'سيارة كاملة';

  static Color statusColor(TripStatus status, GarajiPalette palette) =>
      switch (status) {
        TripStatus.completed => palette.success,
        TripStatus.cancelled => palette.error,
        TripStatus.open ||
        TripStatus.departed ||
        TripStatus.inProgress =>
          palette.statusActive,
        TripStatus.unknown => palette.hint,
      };

  static String? vehicleLabel(TripVehicle? vehicle) {
    if (vehicle == null) return null;
    final name = [vehicle.brand, vehicle.model]
        .where((part) => (part ?? '').isNotEmpty)
        .join(' ');
    final plate = vehicle.plate ?? '';
    if (name.isEmpty && plate.isEmpty) return null;
    if (plate.isEmpty) return name;
    return name.isEmpty ? plate : '$name · $plate';
  }

  static String actorLabel(ActorType? actor) => switch (actor) {
        ActorType.rider => 'الراكب',
        ActorType.captain => 'أنت',
        ActorType.admin => 'الإدارة',
        ActorType.system => 'النظام',
        ActorType.unknown || null => '—',
      };

  static String? reasonsAudience(Ride ride) => switch (ride.cancelledBy) {
        ActorType.rider => 'rider',
        ActorType.captain => 'captain',
        _ => null,
      };

  static String? reasonText(List<CancellationReason> reasons, int? id) {
    if (id == null) return null;
    for (final reason in reasons) {
      if (reason.id == id) return reason.textAr;
    }
    return null;
  }

  static List<RideTimelineEntry> timeline(Ride ride) {
    final known = ride.timeline
        .where((entry) => entry.status != RideStatus.unknown)
        .toList()
      ..sort((a, b) => a.at.compareTo(b.at));
    return known;
  }

  static bool canRate(TripRide entry) =>
      entry.status == RideStatus.completed && entry.ride.captainRating == null;
}
