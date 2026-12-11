import 'package:freezed_annotation/freezed_annotation.dart';

import '../common/converters.dart';

part 'geo.freezed.dart';
part 'geo.g.dart';

@freezed
abstract class GovernorateResolve with _$GovernorateResolve {
  const factory GovernorateResolve({
    @IntFromJson() required int governorateId,
    required String nameAr,
  }) = _GovernorateResolve;

  factory GovernorateResolve.fromJson(Map<String, dynamic> json) =>
      _$GovernorateResolveFromJson(json);
}

@freezed
abstract class ReverseGeocode with _$ReverseGeocode {
  const factory ReverseGeocode({
    @Default('') String address,
    @NullableIntFromJson() int? governorateId,
    String? nameAr,
  }) = _ReverseGeocode;

  factory ReverseGeocode.fromJson(Map<String, dynamic> json) =>
      _$ReverseGeocodeFromJson(json);

  const ReverseGeocode._();

  bool get isInsideServiceArea => governorateId != null;
}

@freezed
abstract class PlaceResult with _$PlaceResult {
  const factory PlaceResult({
    required String name,
    @Default('') String address,
    @NumFromJson() required double lat,
    @NumFromJson() required double lng,
    @NullableIntFromJson() int? governorateId,
  }) = _PlaceResult;

  factory PlaceResult.fromJson(Map<String, dynamic> json) =>
      _$PlaceResultFromJson(json);
}
