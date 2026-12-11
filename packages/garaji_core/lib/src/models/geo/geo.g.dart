// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'geo.dart';

_GovernorateResolve _$GovernorateResolveFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('_GovernorateResolve', json, ($checkedConvert) {
  final val = _GovernorateResolve(
    governorateId: $checkedConvert(
      'governorate_id',
      (v) => const IntFromJson().fromJson(v),
    ),
    nameAr: $checkedConvert('name_ar', (v) => v as String),
  );
  return val;
}, fieldKeyMap: const {'governorateId': 'governorate_id', 'nameAr': 'name_ar'});

Map<String, dynamic> _$GovernorateResolveToJson(_GovernorateResolve instance) =>
    <String, dynamic>{
      'governorate_id': const IntFromJson().toJson(instance.governorateId),
      'name_ar': instance.nameAr,
    };

_ReverseGeocode _$ReverseGeocodeFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('_ReverseGeocode', json, ($checkedConvert) {
  final val = _ReverseGeocode(
    address: $checkedConvert('address', (v) => v as String? ?? ''),
    governorateId: $checkedConvert(
      'governorate_id',
      (v) => const NullableIntFromJson().fromJson(v),
    ),
    nameAr: $checkedConvert('name_ar', (v) => v as String?),
  );
  return val;
}, fieldKeyMap: const {'governorateId': 'governorate_id', 'nameAr': 'name_ar'});

Map<String, dynamic> _$ReverseGeocodeToJson(
  _ReverseGeocode instance,
) => <String, dynamic>{
  'address': instance.address,
  'governorate_id': const NullableIntFromJson().toJson(instance.governorateId),
  'name_ar': instance.nameAr,
};

_PlaceResult _$PlaceResultFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_PlaceResult', json, ($checkedConvert) {
      final val = _PlaceResult(
        name: $checkedConvert('name', (v) => v as String),
        address: $checkedConvert('address', (v) => v as String? ?? ''),
        lat: $checkedConvert('lat', (v) => const NumFromJson().fromJson(v)),
        lng: $checkedConvert('lng', (v) => const NumFromJson().fromJson(v)),
        governorateId: $checkedConvert(
          'governorate_id',
          (v) => const NullableIntFromJson().fromJson(v),
        ),
      );
      return val;
    }, fieldKeyMap: const {'governorateId': 'governorate_id'});

Map<String, dynamic> _$PlaceResultToJson(
  _PlaceResult instance,
) => <String, dynamic>{
  'name': instance.name,
  'address': instance.address,
  'lat': const NumFromJson().toJson(instance.lat),
  'lng': const NumFromJson().toJson(instance.lng),
  'governorate_id': const NullableIntFromJson().toJson(instance.governorateId),
};
