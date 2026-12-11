import 'package:garaji_core/garaji_core.dart';

class ScheduleGroup {
  const ScheduleGroup({required this.label, required this.rides});

  final String label;
  final List<Ride> rides;
}

class SchedulePolicy {
  const SchedulePolicy._();

  static const Duration imminentWindow = Duration(minutes: 30);

  static List<ScheduleGroup> group(List<Ride> rides, {required DateTime now}) {
    final dated = rides.where((ride) => ride.scheduledAt != null).toList()
      ..sort((a, b) => a.scheduledAt!.compareTo(b.scheduledAt!));

    final groups = <String, List<Ride>>{};
    for (final ride in dated) {
      groups.putIfAbsent(dayLabel(ride.scheduledAt!, now: now), () => []).add(ride);
    }
    return [
      for (final entry in groups.entries)
        ScheduleGroup(label: entry.key, rides: List.unmodifiable(entry.value)),
    ];
  }

  static String dayLabel(DateTime instant, {required DateTime now}) {
    final relative = GarajiDates.relativeDay(instant, now: now);
    if (relative == 'اليوم' || relative == 'غداً' || relative == 'أمس') {
      return relative;
    }
    final local = GarajiDates.toBaghdad(instant);
    return '${GarajiDates.weekdaysAr[local.weekday - 1]} $relative';
  }

  static bool isImminent(Ride ride, {required DateTime now}) {
    final at = ride.scheduledAt;
    if (at == null) return false;
    return at.difference(now) <= imminentWindow;
  }

  static String countdown(Ride ride, {required DateTime now}) {
    final at = ride.scheduledAt;
    if (at == null) return '';

    final left = at.difference(now);
    if (left.isNegative) {
      final late = -left;
      if (late.inMinutes < 1) return 'الآن';
      if (late.inMinutes < 60) return 'متأخّر ${late.inMinutes} دقيقة';
      return 'متأخّر ${late.inHours} ساعة';
    }
    if (left.inMinutes < 1) return 'الآن';
    if (left.inMinutes < 60) return 'بعد ${left.inMinutes} دقيقة';
    if (left.inHours < 24) return 'بعد ${left.inHours} ساعة';
    return 'بعد ${left.inDays} يوم';
  }

  static String modeLabel(Ride ride) =>
      ride.isSeatMode ? 'مقاعد (${ride.seats}${ride.frontSeat ? '، منها الأمامي' : ''})' : 'سيارة كاملة';

  static int? tripIdFor(Ride ride) => ride.captainTripId;
}
