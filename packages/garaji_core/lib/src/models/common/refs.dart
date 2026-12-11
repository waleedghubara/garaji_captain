import 'package:freezed_annotation/freezed_annotation.dart';

import 'converters.dart';

part 'refs.freezed.dart';
part 'refs.g.dart';

@freezed
abstract class GovernorateRef with _$GovernorateRef {
  const factory GovernorateRef({
    @IntFromJson() required int id,
    required String nameAr,
  }) = _GovernorateRef;

  factory GovernorateRef.fromJson(Map<String, dynamic> json) =>
      _$GovernorateRefFromJson(json);
}

@freezed
abstract class RidePoint with _$RidePoint {
  const factory RidePoint({
    @NumFromJson() required double lat,
    @NumFromJson() required double lng,
    String? address,
    @NullableIntFromJson() int? governorateId,
  }) = _RidePoint;

  factory RidePoint.fromJson(Map<String, dynamic> json) =>
      _$RidePointFromJson(json);
}

@freezed
abstract class RouteInfo with _$RouteInfo {
  const factory RouteInfo({
    @IntFromJson() required int distanceM,
    @IntFromJson() required int durationS,
    String? polyline,
  }) = _RouteInfo;

  factory RouteInfo.fromJson(Map<String, dynamic> json) =>
      _$RouteInfoFromJson(json);
}

@freezed
abstract class PriceLine with _$PriceLine {
  const factory PriceLine({
    required String key,
    required String labelAr,
    @IntFromJson() required int amount,
  }) = _PriceLine;

  factory PriceLine.fromJson(Map<String, dynamic> json) =>
      _$PriceLineFromJson(json);
}

@freezed
abstract class CaptainRef with _$CaptainRef {
  const factory CaptainRef({
    @IntFromJson() required int id,
    required String name,
    String? phone,
    @NumFromJson() @Default(5) double rating,
    String? photo,
  }) = _CaptainRef;

  factory CaptainRef.fromJson(Map<String, dynamic> json) =>
      _$CaptainRefFromJson(json);
}

@freezed
abstract class RiderRef with _$RiderRef {
  const factory RiderRef({
    required String name,
    String? phone,
    @NumFromJson() @Default(5) double rating,
  }) = _RiderRef;

  factory RiderRef.fromJson(Map<String, dynamic> json) =>
      _$RiderRefFromJson(json);
}

@freezed
abstract class VehicleRef with _$VehicleRef {
  const factory VehicleRef({
    String? brand,
    String? model,
    String? color,
    String? plate,
  }) = _VehicleRef;

  factory VehicleRef.fromJson(Map<String, dynamic> json) =>
      _$VehicleRefFromJson(json);

  const VehicleRef._();

  String get displayName {
    final parts = [brand, model].where((p) => (p ?? '').isNotEmpty).toList();
    final name = parts.join(' ');
    return (color ?? '').isEmpty ? name : '$name — $color';
  }
}

@freezed
abstract class VehicleTypeRef with _$VehicleTypeRef {
  const factory VehicleTypeRef({
    @IntFromJson() required int id,
    @Default('') String nameAr,
    @IntFromJson() @Default(4) int seatsCount,
  }) = _VehicleTypeRef;

  factory VehicleTypeRef.fromJson(Map<String, dynamic> json) =>
      _$VehicleTypeRefFromJson(json);
}

@freezed
abstract class TierRef with _$TierRef {
  const factory TierRef({
    @IntFromJson() required int id,
    required String nameAr,
  }) = _TierRef;

  factory TierRef.fromJson(Map<String, dynamic> json) =>
      _$TierRefFromJson(json);
}
