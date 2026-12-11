// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'geo_point.dart';

_GeoPoint _$GeoPointFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_GeoPoint', json, ($checkedConvert) {
      final val = _GeoPoint(
        lat: $checkedConvert('lat', (v) => const NumFromJson().fromJson(v)),
        lng: $checkedConvert('lng', (v) => const NumFromJson().fromJson(v)),
      );
      return val;
    });

Map<String, dynamic> _$GeoPointToJson(_GeoPoint instance) => <String, dynamic>{
  'lat': const NumFromJson().toJson(instance.lat),
  'lng': const NumFromJson().toJson(instance.lng),
};
