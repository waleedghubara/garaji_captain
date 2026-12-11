import 'package:freezed_annotation/freezed_annotation.dart';

import '../common/converters.dart';
import '../common/refs.dart';
import '../enums/enums.dart';
import '../rides/ride.dart';

part 'captain_models.freezed.dart';
part 'captain_models.g.dart';

@freezed
abstract class CaptainPresence with _$CaptainPresence {
  const factory CaptainPresence({
    @IntFromJson() required int captainId,
    @JsonKey(unknownEnumValue: CaptainMode.unknown)
    @Default(CaptainMode.offline)
    CaptainMode mode,
    @NullableIntFromJson() int? vehicleId,
    @NullableIntFromJson() int? seatsFromGovernorateId,
    @NullableIntFromJson() int? seatsToGovernorateId,

    @NullableIntFromJson() int? seatsOffered,

    @NullableBoolFromJson() bool? frontSeatOffered,
    @NullableNumFromJson() double? lat,
    @NullableNumFromJson() double? lng,
    @NullableNumFromJson() double? heading,
    @NullableDateTimeIsoConverter() DateTime? locationUpdatedAt,
    @NullableDateTimeIsoConverter() DateTime? modeChangedAt,
    @NullableIntFromJson() int? currentTripId,
  }) = _CaptainPresence;

  factory CaptainPresence.fromJson(Map<String, dynamic> json) =>
      _$CaptainPresenceFromJson(json);

  const CaptainPresence._();

  bool get isOnline => mode.isOnline;
  bool get isOnTrip => currentTripId != null;
  bool get hasSeatsRoute =>
      seatsFromGovernorateId != null && seatsToGovernorateId != null;
}

@freezed
abstract class CaptainAccountState with _$CaptainAccountState {
  const factory CaptainAccountState({
    @JsonKey(unknownEnumValue: AccountStatus.unknown)
    @Default(AccountStatus.pending)
    AccountStatus status,
    @BoolFromJson() @Default(false) bool isSuspended,
    @NumFromJson() @Default(0) double walletBalance,
    @BoolFromJson() @Default(false) bool isWalletLocked,
  }) = _CaptainAccountState;

  factory CaptainAccountState.fromJson(Map<String, dynamic> json) =>
      _$CaptainAccountStateFromJson(json);

  const CaptainAccountState._();

  bool get canGoOnline =>
      status.isApproved && !isSuspended && !isWalletLocked;
}

@freezed
abstract class CaptainStatus with _$CaptainStatus {
  const factory CaptainStatus({
    @IntFromJson() required int captainId,
    @JsonKey(unknownEnumValue: CaptainMode.unknown)
    @Default(CaptainMode.offline)
    CaptainMode mode,
    @NullableIntFromJson() int? vehicleId,
    @NullableIntFromJson() int? seatsFromGovernorateId,
    @NullableIntFromJson() int? seatsToGovernorateId,

    @NullableIntFromJson() int? seatsOffered,

    @NullableBoolFromJson() bool? frontSeatOffered,
    @NullableNumFromJson() double? lat,
    @NullableNumFromJson() double? lng,
    @NullableNumFromJson() double? heading,
    @NullableDateTimeIsoConverter() DateTime? locationUpdatedAt,
    @NullableDateTimeIsoConverter() DateTime? modeChangedAt,
    @NullableIntFromJson() int? currentTripId,
    @Default(CaptainAccountState()) CaptainAccountState account,
    @NullableIntFromJson() int? activeTripId,
    @IntFromJson() @Default(0) int pendingOffers,
  }) = _CaptainStatus;

  factory CaptainStatus.fromJson(Map<String, dynamic> json) =>
      _$CaptainStatusFromJson(json);

  const CaptainStatus._();

  CaptainPresence get presence => CaptainPresence(
        captainId: captainId,
        mode: mode,
        vehicleId: vehicleId,
        seatsFromGovernorateId: seatsFromGovernorateId,
        seatsToGovernorateId: seatsToGovernorateId,
        seatsOffered: seatsOffered,
        frontSeatOffered: frontSeatOffered,
        lat: lat,
        lng: lng,
        heading: heading,
        locationUpdatedAt: locationUpdatedAt,
        modeChangedAt: modeChangedAt,
        currentTripId: currentTripId,
      );

  bool get isOnline => mode.isOnline;

  bool get isModeLocked => (currentTripId ?? activeTripId) != null;
}

@freezed
abstract class SeatRoutePrice with _$SeatRoutePrice {
  const factory SeatRoutePrice({
    @IntFromJson() required int vehicleTypeId,
    @Default('') String vehicleTypeNameAr,
    @IntFromJson() @Default(4) int seatsCount,
    @IntFromJson() required int seatPrice,
    @IntFromJson() required int frontSeatPrice,
    @NumFromJson() @Default(0) double frontSeatPercent,

    @Default(<SeatTierPrice>[]) List<SeatTierPrice> tiers,
  }) = _SeatRoutePrice;

  factory SeatRoutePrice.fromJson(Map<String, dynamic> json) =>
      _$SeatRoutePriceFromJson(json);
}

@freezed
abstract class SeatTierPrice with _$SeatTierPrice {
  const factory SeatTierPrice({
    @IntFromJson() required int tierId,
    required String nameAr,
    @IntFromJson() required int seatPrice,
    @IntFromJson() required int frontSeatPrice,
  }) = _SeatTierPrice;

  factory SeatTierPrice.fromJson(Map<String, dynamic> json) =>
      _$SeatTierPriceFromJson(json);
}

@freezed
abstract class LocationPoint with _$LocationPoint {
  const factory LocationPoint({
    @NumFromJson() required double lat,
    @NumFromJson() required double lng,
    @NullableNumFromJson() double? heading,
    @NullableNumFromJson() double? speed,
    @NullableNumFromJson() double? accuracy,
    @DateTimeIsoConverter() required DateTime recordedAt,
  }) = _LocationPoint;

  factory LocationPoint.fromJson(Map<String, dynamic> json) =>
      _$LocationPointFromJson(json);
}

@freezed
abstract class LocationAck with _$LocationAck {
  const factory LocationAck({
    @IntFromJson() @Default(0) int accepted,
    @BoolFromJson() @Default(false) bool stale,
    @NullableDateTimeIsoConverter() DateTime? serverTime,
    @JsonKey(unknownEnumValue: CaptainMode.unknown)
    @Default(CaptainMode.offline)
    CaptainMode mode,
    @NullableIntFromJson() int? currentTripId,
  }) = _LocationAck;

  factory LocationAck.fromJson(Map<String, dynamic> json) =>
      _$LocationAckFromJson(json);

  const LocationAck._();

  bool get shouldStopService => mode == CaptainMode.offline;
}

@freezed
abstract class Offer with _$Offer {
  const factory Offer({
    @IntFromJson() required int offerId,
    required Ride ride,
    @IntFromJson() @Default(1) int wave,
    @DateTimeIsoConverter() required DateTime expiresAt,
    @NullableIntFromJson() int? distanceM,
    @IntFromJson() required int price,
    @IntFromJson() required int commissionAmount,
    @IntFromJson() required int captainEarnings,
    RiderRef? rider,
  }) = _Offer;

  factory Offer.fromJson(Map<String, dynamic> json) => _$OfferFromJson(json);

  const Offer._();

  int get rideId => ride.id;
  bool get isSeatOffer => ride.isSeatMode;
  bool get isScheduled => ride.scheduledAt != null;
}

@freezed
abstract class TripRide with _$TripRide {
  const factory TripRide({
    required Ride ride,
    RiderRef? rider,
    RidePoint? pickup,
    @NullableIntFromJson() int? pickupOrder,
    @JsonKey(unknownEnumValue: RideStatus.unknown) required RideStatus status,
  }) = _TripRide;

  factory TripRide.fromJson(Map<String, dynamic> json) =>
      _$TripRideFromJson(json);

  const TripRide._();

  int get rideId => ride.id;
  bool get isFinished =>
      status.isTerminal || status == RideStatus.noShow;
}

@freezed
abstract class CaptainTrip with _$CaptainTrip {
  const factory CaptainTrip({
    @IntFromJson() required int id,
    @JsonKey(unknownEnumValue: TripStatus.unknown) required TripStatus status,
    @JsonKey(unknownEnumValue: TripMode.unknown)
    @Default(TripMode.fullCar)
    TripMode mode,
    TripVehicle? vehicle,

    TierRef? tier,
    GovernorateRef? fromGovernorate,
    GovernorateRef? toGovernorate,
    @NullableIntFromJson() int? seatsTotal,
    @IntFromJson() @Default(0) int seatsTaken,

    @BoolFromJson() @Default(false) bool frontSeatOpen,
    @BoolFromJson() @Default(false) bool frontSeatTaken,
    @NullableDateTimeIsoConverter() DateTime? scheduledAt,
    @NullableDateTimeIsoConverter() DateTime? departedAt,
    @NullableDateTimeIsoConverter() DateTime? startedAt,
    @NullableDateTimeIsoConverter() DateTime? completedAt,
    @IntFromJson() @Default(0) int cashTotal,
    @Default(<TripRide>[]) List<TripRide> rides,
  }) = _CaptainTrip;

  factory CaptainTrip.fromJson(Map<String, dynamic> json) =>
      _$CaptainTripFromJson(json);

  const CaptainTrip._();

  bool get isSeatTrip => mode.isSeat;

  bool get canDepart =>
      isSeatTrip && status == TripStatus.open && seatsTaken >= 1;

  bool get canStart {
    if (rides.isEmpty) return false;
    final anyOnboard = rides.any((r) => r.status == RideStatus.onboard);
    final allSettled = rides.every(
      (r) => r.status == RideStatus.onboard || r.isFinished,
    );
    return anyOnboard && allSettled;
  }

  bool get canComplete =>
      status == TripStatus.inProgress &&
      rides.every((r) => r.isFinished || r.status == RideStatus.inProgress);

  List<TripRide> get activeRides =>
      rides.where((r) => !r.isFinished).toList(growable: false);
}

@freezed
abstract class TripVehicle with _$TripVehicle {
  const factory TripVehicle({
    @NullableIntFromJson() int? id,
    String? brand,
    String? model,
    String? plate,
    @NullableIntFromJson() int? seatsCount,
  }) = _TripVehicle;

  factory TripVehicle.fromJson(Map<String, dynamic> json) =>
      _$TripVehicleFromJson(json);
}

@freezed
abstract class StatsPoint with _$StatsPoint {
  const factory StatsPoint({
    required String date,
    @IntFromJson() @Default(0) int earnings,
    @IntFromJson() @Default(0) int trips,
  }) = _StatsPoint;

  factory StatsPoint.fromJson(Map<String, dynamic> json) =>
      _$StatsPointFromJson(json);
}

@freezed
abstract class CaptainStats with _$CaptainStats {
  const factory CaptainStats({
    @Default('week') String period,
    String? from,
    String? to,
    @IntFromJson() @Default(0) int tripsTotal,
    @IntFromJson() @Default(0) int tripsCompleted,
    @IntFromJson() @Default(0) int tripsCancelled,
    @IntFromJson() @Default(0) int earningsNet,
    @IntFromJson() @Default(0) int commissionTotal,
    @IntFromJson() @Default(0) int mailTotal,
    @IntFromJson() @Default(0) int mailEarnings,
    @Default(<StatsPoint>[]) List<StatsPoint> series,
  }) = _CaptainStats;

  factory CaptainStats.fromJson(Map<String, dynamic> json) =>
      _$CaptainStatsFromJson(json);

  const CaptainStats._();

  double get completionRate =>
      tripsTotal == 0 ? 0 : tripsCompleted / tripsTotal;
}

@freezed
abstract class Vehicle with _$Vehicle {
  const factory Vehicle({
    @IntFromJson() required int id,
    required String brand,
    required String model,
    @NullableIntFromJson() int? year,
    String? color,
    required String plateNumber,
    String? chassisNumber,
    @IntFromJson() required int vehicleTypeId,

    VehicleTypeRef? vehicleType,
    @NullableIntFromJson() int? seatsCount,
    @JsonKey(unknownEnumValue: ApprovalStatus.unknown)
    @Default(ApprovalStatus.pending)
    ApprovalStatus status,
    String? adminNotes,
    String? vehicleImage,
    String? registrationImage,
    @Default(<String>[]) List<String> registrationImages,
    String? insuranceImage,
    String? insuranceExpiry,
    @BoolFromJson() @Default(true) bool isActive,
    @BoolFromJson() @Default(false) bool isDefault,

    @Default(<String>['full_car', 'seats', 'mail']) List<String> services,

    @Default(<String, String?>{}) Map<String, String?> fieldValues,
  }) = _Vehicle;

  factory Vehicle.fromJson(Map<String, dynamic> json) =>
      _$VehicleFromJson(json);

  const Vehicle._();

  bool get isApproved => status == ApprovalStatus.approved;
  String get displayName => '$brand $model';

  int? get effectiveSeats => seatsCount ?? vehicleType?.seatsCount;

  bool serves(CaptainMode mode) => mode == CaptainMode.offline || services.contains(mode.value);

  bool get servesMail => services.contains('mail');
}
