import 'package:freezed_annotation/freezed_annotation.dart';

import '../common/converters.dart';
import '../common/refs.dart';
import '../config/cancel_rules.dart';
import '../enums/enums.dart';
import '../pricing/quote.dart';

part 'ride.freezed.dart';
part 'ride.g.dart';

@freezed
abstract class CaptainLocation with _$CaptainLocation {
  const factory CaptainLocation({
    @NumFromJson() required double lat,
    @NumFromJson() required double lng,
    @NullableNumFromJson() double? heading,
    @DateTimeIsoConverter() required DateTime updatedAt,
    @NullableIntFromJson() int? etaS,
    @NullableIntFromJson() int? distanceM,

    @Default(<TrailPoint>[]) List<TrailPoint> trail,
    @Default(false) bool snapped,
  }) = _CaptainLocation;

  factory CaptainLocation.fromJson(Map<String, dynamic> json) =>
      _$CaptainLocationFromJson(json);
}

@freezed
abstract class TrailPoint with _$TrailPoint {
  const factory TrailPoint({
    @NumFromJson() required double lat,
    @NumFromJson() required double lng,
  }) = _TrailPoint;

  factory TrailPoint.fromJson(Map<String, dynamic> json) => _$TrailPointFromJson(json);
}

@freezed
abstract class SeatTrip with _$SeatTrip {
  const factory SeatTrip({
    @IntFromJson() required int seatsTotal,
    @IntFromJson() required int seatsTaken,
    @JsonKey(unknownEnumValue: TripStatus.unknown)
    @Default(TripStatus.open)
    TripStatus status,
  }) = _SeatTrip;

  factory SeatTrip.fromJson(Map<String, dynamic> json) =>
      _$SeatTripFromJson(json);

  const SeatTrip._();

  int get seatsRemaining =>
      (seatsTotal - seatsTaken) < 0 ? 0 : seatsTotal - seatsTaken;
  double get progress => seatsTotal == 0 ? 0 : seatsTaken / seatsTotal;
  bool get hasDeparted => status != TripStatus.open;
}

@freezed
abstract class RideTimelineEntry with _$RideTimelineEntry {
  const factory RideTimelineEntry({
    @JsonKey(unknownEnumValue: RideStatus.unknown) required RideStatus status,
    @DateTimeIsoConverter() required DateTime at,
    @JsonKey(unknownEnumValue: ActorType.unknown)
    @Default(ActorType.system)
    ActorType actorType,
  }) = _RideTimelineEntry;

  factory RideTimelineEntry.fromJson(Map<String, dynamic> json) =>
      _$RideTimelineEntryFromJson(json);
}

@freezed
abstract class Ride with _$Ride {
  const factory Ride({
    @IntFromJson() required int id,
    @JsonKey(unknownEnumValue: RideStatus.unknown) required RideStatus status,
    @JsonKey(unknownEnumValue: RideMode.unknown)
    @Default(RideMode.fullCar)
    RideMode mode,
    @IntFromJson() @Default(1) int seats,

    @BoolFromJson() @Default(false) bool frontSeat,
    @IntFromJson() required int vehicleTypeId,
    TierRef? tier,
    required RidePoint pickup,
    required RidePoint dropoff,
    GovernorateRef? fromGovernorate,
    GovernorateRef? toGovernorate,
    @NullableDateTimeIsoConverter() DateTime? scheduledAt,
    @Default(RideOptions()) RideOptions options,
    @JsonKey(unknownEnumValue: PaymentMethod.unknown)
    @Default(PaymentMethod.cash)
    PaymentMethod paymentMethod,
    @JsonKey(unknownEnumValue: PaymentStatus.unknown)
    @Default(PaymentStatus.pending)
    PaymentStatus paymentStatus,
    @IntFromJson() required int priceTotal,
    @Default(<PriceLine>[]) List<PriceLine> priceBreakdown,
    RouteInfo? route,
    @IntFromJson() @Default(0) int dispatchWave,
    @NullableDateTimeIsoConverter() DateTime? waveStartedAt,
    @NullableDateTimeIsoConverter() DateTime? expiresAt,
    @NullableDateTimeIsoConverter() DateTime? acceptedAt,
    @NullableDateTimeIsoConverter() DateTime? headingAt,
    @NullableDateTimeIsoConverter() DateTime? arrivedAt,
    @NullableDateTimeIsoConverter() DateTime? onboardAt,
    @NullableDateTimeIsoConverter() DateTime? startedAt,
    @NullableDateTimeIsoConverter() DateTime? completedAt,
    @NullableDateTimeIsoConverter() DateTime? cancelledAt,
    @JsonKey(unknownEnumValue: ActorType.unknown) ActorType? cancelledBy,
    @NullableIntFromJson() int? cancelReasonId,
    String? cancelNote,
    String? notes,
    @NullableIntFromJson() int? riderRating,
    @NullableIntFromJson() int? captainRating,
    @IntFromJson() @Default(0) int commissionAmount,
    CaptainRef? captain,
    VehicleRef? vehicle,
    @NullableIntFromJson() int? captainTripId,

    RiderRef? rider,
    CaptainLocation? captainLocation,
    SeatTrip? seatTrip,
    @Default(<RideTimelineEntry>[]) List<RideTimelineEntry> timeline,
    @DateTimeIsoConverter() required DateTime createdAt,
  }) = _Ride;

  factory Ride.fromJson(Map<String, dynamic> json) => _$RideFromJson(json);

  const Ride._();

  bool get isSeatMode => mode == RideMode.seat;
  bool get isScheduled => scheduledAt != null;
  bool get isActive => status.isActive;
  bool get isTerminal => status.isTerminal;

  bool canCancelBy(CancelRules rules) => rules.allows(
        isSeatMode ? CancelKind.seats : CancelKind.fullCar,
        CancelActor.rider,
        status.value,
      );

  bool get canRate => status == RideStatus.completed && riderRating == null;

  int get captainEarnings => priceTotal - commissionAmount;

  String get routeLabel {
    final from = fromGovernorate?.nameAr ?? '';
    final to = toGovernorate?.nameAr ?? '';
    return from.isEmpty || to.isEmpty ? '' : '$from ← $to';
  }
}
