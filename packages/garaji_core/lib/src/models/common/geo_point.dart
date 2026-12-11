import 'package:freezed_annotation/freezed_annotation.dart';

import 'converters.dart';

part 'geo_point.freezed.dart';
part 'geo_point.g.dart';

@freezed
abstract class GeoPoint with _$GeoPoint {
  const factory GeoPoint({
    @NumFromJson() required double lat,
    @NumFromJson() required double lng,
  }) = _GeoPoint;

  factory GeoPoint.fromJson(Map<String, dynamic> json) =>
      _$GeoPointFromJson(json);
}
