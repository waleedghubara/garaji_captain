import 'package:garaji_core/garaji_core.dart';

enum TripActionKind {
  rideStatus,

  tripDepart,

  tripStart,

  tripComplete,

  finish,
}

const TripAction finishTripAction = TripAction(
  label: 'انتهت الرحلة',
  kind: TripActionKind.finish,
);

class TripAction {
  const TripAction({
    required this.label,
    required this.kind,
    this.wireStatus,
    this.confirmTitle,
    this.confirmBody,
    this.danger = false,
  });

  final String label;
  final TripActionKind kind;

  final String? wireStatus;

  final String? confirmTitle;
  final String? confirmBody;

  final bool danger;

  bool get needsConfirm => confirmTitle != null;
}

class TripActionBar {
  const TripActionBar({this.primary, this.secondary, this.note});

  final TripAction? primary;
  final TripAction? secondary;

  final String? note;

  bool get isEmpty => primary == null && secondary == null;
}

class TripActions {
  const TripActions._();

  static TripActionBar forRide(RideStatus status) => switch (status) {
        RideStatus.accepted || RideStatus.waitingDeparture => const
            TripActionBar(
            primary: TripAction(
              label: 'متوجه إلى الراكب',
              kind: TripActionKind.rideStatus,
              wireStatus: 'heading_to',
            ),
          ),
        RideStatus.headingTo => const TripActionBar(
            primary: TripAction(
              label: 'وصلت',
              kind: TripActionKind.rideStatus,
              wireStatus: 'arrived',
            ),
          ),
        RideStatus.inProgress => const TripActionBar(
            primary: TripAction(
              label: 'نزل',
              kind: TripActionKind.rideStatus,
              wireStatus: 'dropped',
            ),
          ),
        RideStatus.arrived => const TripActionBar(
            primary: TripAction(
              label: 'الراكب صعد',
              kind: TripActionKind.rideStatus,
              wireStatus: 'onboard',
            ),
            secondary: TripAction(
              label: 'لم يحضر',
              kind: TripActionKind.rideStatus,
              wireStatus: 'no_show',
              confirmTitle: 'الراكب لم يحضر؟',
              confirmBody: 'سيُنهى الحجز وتُعاد الأجرة للراكب، ولا يمكن التراجع.',
              danger: true,
            ),
          ),
        _ => const TripActionBar(),
      };

  static RidePoint? navigationTarget(TripRide entry) => switch (entry.status) {
        RideStatus.accepted ||
        RideStatus.waitingDeparture ||
        RideStatus.headingTo ||
        RideStatus.arrived =>
          entry.pickup ?? entry.ride.pickup,
        RideStatus.onboard || RideStatus.inProgress => entry.ride.dropoff,
        _ => null,
      };

  static RidePoint? navigationRoadPoint(TripRide entry) {
    final target = navigationTarget(entry);
    if (target == null) return null;

    final line = PolylineCodec.decode(entry.ride.route?.polyline);
    if (line.length < 2) return null;

    final end = _samePoint(target, entry.ride.pickup)
        ? line.first
        : _samePoint(target, entry.ride.dropoff)
            ? line.last
            : null;
    if (end == null) return null;
    return RidePoint(lat: end.latitude, lng: end.longitude);
  }

  static bool _samePoint(RidePoint a, RidePoint b) =>
      (a.lat - b.lat).abs() < 1e-6 && (a.lng - b.lng).abs() < 1e-6;

  static TripActionBar forFullCar(CaptainTrip trip) {
    if (trip.rides.isEmpty) {
      return const TripActionBar(note: 'لا يوجد حجز في هذه الرحلة');
    }

    final ride = trip.rides.first;

    return switch (ride.status) {
      RideStatus.onboard => const TripActionBar(
          primary: TripAction(
            label: 'ابدأ الرحلة',
            kind: TripActionKind.tripStart,
          ),
        ),
      RideStatus.inProgress => const TripActionBar(
          primary: TripAction(
            label: 'إنهاء الرحلة',
            kind: TripActionKind.tripComplete,
            confirmTitle: 'إنهاء الرحلة؟',
            confirmBody: 'سيُسجَّل وصول الراكب وتُحتسب الأجرة.',
          ),
        ),
      RideStatus.noShow => const TripActionBar(note: 'سُجّل عدم حضور الراكب'),
      RideStatus.completed => const TripActionBar(primary: finishTripAction),
      _ when ride.status.isCancelled => const TripActionBar(
          note: 'أُلغيت هذه الرحلة',
        ),
      _ => _orNote(ride.status),
    };
  }

  static TripActionBar forSeatTrip(CaptainTrip trip) {
    switch (trip.status) {
      case TripStatus.open:
        if (trip.seatsTaken < 1 || trip.rides.isEmpty) {
          return const TripActionBar(note: 'بانتظار ركاب…');
        }
        return const TripActionBar(
          primary: TripAction(
            label: 'انطلق الآن',
            kind: TripActionKind.tripDepart,
            confirmTitle: 'الانطلاق الآن؟',
            confirmBody: 'سيتم إغلاق الرحلة أمام الركاب الجدد.',
          ),
        );

      case TripStatus.departed:
        final anyOnboard =
            trip.rides.any((entry) => entry.status == RideStatus.onboard);
        final allSettled = trip.rides.every(
          (entry) => entry.status == RideStatus.onboard || entry.isFinished,
        );

        if (anyOnboard && allSettled) {
          return const TripActionBar(
            primary: TripAction(
              label: 'ابدأ الرحلة',
              kind: TripActionKind.tripStart,
            ),
          );
        }
        return TripActionBar(note: _pendingNote(trip));

      case TripStatus.inProgress:
        final remaining =
            trip.rides.where((entry) => !entry.isFinished).length;
        if (remaining > 0) {
          return TripActionBar(note: 'أنزِل الركاب المتبقّين ($remaining)');
        }
        return const TripActionBar(
          primary: TripAction(
            label: 'إنهاء الرحلة',
            kind: TripActionKind.tripComplete,
            confirmTitle: 'إنهاء الرحلة؟',
            confirmBody: 'سيُسجَّل وصول الركاب وتُحتسب الأجرة.',
          ),
        );

      case TripStatus.completed:
        return const TripActionBar(primary: finishTripAction);
      case TripStatus.cancelled:
        return const TripActionBar(note: 'أُلغيت هذه الرحلة');
      case TripStatus.unknown:
        return const TripActionBar(
          note: 'حالة لا يعرفها هذا الإصدار — حدّث التطبيق',
        );
    }
  }

  static TripActionBar forSeatRide(CaptainTrip trip, TripRide entry) =>
      trip.status == TripStatus.open
          ? const TripActionBar()
          : forRide(entry.status);

  static String _pendingNote(CaptainTrip trip) {
    final pending = trip.rides
        .where((entry) => entry.status != RideStatus.onboard &&
            !entry.isFinished,)
        .length;

    if (pending > 0) return 'أنهِ ركّابك المتبقّين ($pending)';

    return 'لا راكب في السيارة — ألغِ الرحلة أو انتظر';
  }

  static TripActionBar _orNote(RideStatus status) {
    final bar = forRide(status);
    if (!bar.isEmpty) return bar;

    return TripActionBar(
      note: status == RideStatus.unknown
          ? 'حالة لا يعرفها هذا الإصدار — حدّث التطبيق'
          : StatusLabels.rideForCaptain(status),
    );
  }
}
