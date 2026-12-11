import 'package:garaji_core/garaji_core.dart';

import 'trip_actions.dart';

class SeatRoster {
  const SeatRoster._();

  static List<TripRide> booked(CaptainTrip trip) =>
      [for (final entry in trip.rides) if (!entry.status.isCancelled) entry];

  static String? describeChange(CaptainTrip? previous, CaptainTrip next) {
    if (previous == null || next.status != TripStatus.open) return null;

    final before = {for (final entry in booked(previous)) entry.rideId: entry};
    final after = {for (final entry in booked(next)) entry.rideId: entry};

    final joined = after.keys.where((id) => !before.containsKey(id)).toList();
    final left = before.keys.where((id) => !after.containsKey(id)).toList();

    if (joined.isEmpty && left.isEmpty) return null;

    if (joined.isEmpty) {
      return left.length == 1 ? 'ألغى راكب حجزه' : 'ألغى ${left.length} ركاب';
    }

    final names = joined
        .map((id) => after[id]?.rider?.name)
        .whereType<String>()
        .where((name) => name.isNotEmpty)
        .toList();

    if (left.isNotEmpty) {
      return 'انضم ${joined.length} وألغى ${left.length}';
    }
    if (joined.length > 1) return 'انضم ${joined.length} ركاب جدد';

    return names.isEmpty ? 'انضم راكب جديد' : 'انضم راكب جديد: ${names.first}';
  }

  static List<TripRide> inPickupOrder(CaptainTrip trip) {
    final ordered = booked(trip);
    ordered.sort((a, b) {
      final left = a.pickupOrder;
      final right = b.pickupOrder;
      if (left == null && right == null) return a.rideId.compareTo(b.rideId);
      if (left == null) return 1;
      if (right == null) return -1;
      return left.compareTo(right);
    });
    return List.unmodifiable(ordered);
  }

  static TripRide? focus(CaptainTrip trip) {
    final ordered = inPickupOrder(trip);
    for (final entry in ordered) {
      if (!TripActions.forSeatRide(trip, entry).isEmpty) return entry;
    }
    for (final entry in ordered) {
      if (!entry.isFinished) return entry;
    }
    return ordered.isEmpty ? null : ordered.first;
  }

  static String ridersLabel(CaptainTrip trip) {
    final ordered = inPickupOrder(trip);
    if (trip.status == TripStatus.open) return 'الركاب المحجوزون (${ordered.length})';
    final current = focus(trip);
    final remaining = ordered.where((entry) => !entry.isFinished && entry != current).length;
    return remaining > 0 ? 'الركاب المتبقّون ($remaining)' : 'كل الركاب (${ordered.length})';
  }
}
