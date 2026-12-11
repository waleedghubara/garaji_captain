// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'refs.dart';

_GovernorateRef _$GovernorateRefFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_GovernorateRef', json, ($checkedConvert) {
      final val = _GovernorateRef(
        id: $checkedConvert('id', (v) => const IntFromJson().fromJson(v)),
        nameAr: $checkedConvert('name_ar', (v) => v as String),
      );
      return val;
    }, fieldKeyMap: const {'nameAr': 'name_ar'});

Map<String, dynamic> _$GovernorateRefToJson(_GovernorateRef instance) =>
    <String, dynamic>{
      'id': const IntFromJson().toJson(instance.id),
      'name_ar': instance.nameAr,
    };

_RidePoint _$RidePointFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_RidePoint', json, ($checkedConvert) {
      final val = _RidePoint(
        lat: $checkedConvert('lat', (v) => const NumFromJson().fromJson(v)),
        lng: $checkedConvert('lng', (v) => const NumFromJson().fromJson(v)),
        address: $checkedConvert('address', (v) => v as String?),
        governorateId: $checkedConvert(
          'governorate_id',
          (v) => const NullableIntFromJson().fromJson(v),
        ),
      );
      return val;
    }, fieldKeyMap: const {'governorateId': 'governorate_id'});

Map<String, dynamic> _$RidePointToJson(
  _RidePoint instance,
) => <String, dynamic>{
  'lat': const NumFromJson().toJson(instance.lat),
  'lng': const NumFromJson().toJson(instance.lng),
  'address': instance.address,
  'governorate_id': const NullableIntFromJson().toJson(instance.governorateId),
};

_RouteInfo _$RouteInfoFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_RouteInfo',
  json,
  ($checkedConvert) {
    final val = _RouteInfo(
      distanceM: $checkedConvert(
        'distance_m',
        (v) => const IntFromJson().fromJson(v),
      ),
      durationS: $checkedConvert(
        'duration_s',
        (v) => const IntFromJson().fromJson(v),
      ),
      polyline: $checkedConvert('polyline', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {'distanceM': 'distance_m', 'durationS': 'duration_s'},
);

Map<String, dynamic> _$RouteInfoToJson(_RouteInfo instance) =>
    <String, dynamic>{
      'distance_m': const IntFromJson().toJson(instance.distanceM),
      'duration_s': const IntFromJson().toJson(instance.durationS),
      'polyline': instance.polyline,
    };

_PriceLine _$PriceLineFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_PriceLine',
  json,
  ($checkedConvert) {
    final val = _PriceLine(
      key: $checkedConvert('key', (v) => v as String),
      labelAr: $checkedConvert('label_ar', (v) => v as String),
      amount: $checkedConvert('amount', (v) => const IntFromJson().fromJson(v)),
    );
    return val;
  },
  fieldKeyMap: const {'labelAr': 'label_ar'},
);

Map<String, dynamic> _$PriceLineToJson(_PriceLine instance) =>
    <String, dynamic>{
      'key': instance.key,
      'label_ar': instance.labelAr,
      'amount': const IntFromJson().toJson(instance.amount),
    };

_CaptainRef _$CaptainRefFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_CaptainRef', json, ($checkedConvert) {
      final val = _CaptainRef(
        id: $checkedConvert('id', (v) => const IntFromJson().fromJson(v)),
        name: $checkedConvert('name', (v) => v as String),
        phone: $checkedConvert('phone', (v) => v as String?),
        rating: $checkedConvert(
          'rating',
          (v) => v == null ? 5 : const NumFromJson().fromJson(v),
        ),
        photo: $checkedConvert('photo', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$CaptainRefToJson(_CaptainRef instance) =>
    <String, dynamic>{
      'id': const IntFromJson().toJson(instance.id),
      'name': instance.name,
      'phone': instance.phone,
      'rating': const NumFromJson().toJson(instance.rating),
      'photo': instance.photo,
    };

_RiderRef _$RiderRefFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_RiderRef', json, ($checkedConvert) {
      final val = _RiderRef(
        name: $checkedConvert('name', (v) => v as String),
        phone: $checkedConvert('phone', (v) => v as String?),
        rating: $checkedConvert(
          'rating',
          (v) => v == null ? 5 : const NumFromJson().fromJson(v),
        ),
      );
      return val;
    });

Map<String, dynamic> _$RiderRefToJson(_RiderRef instance) => <String, dynamic>{
  'name': instance.name,
  'phone': instance.phone,
  'rating': const NumFromJson().toJson(instance.rating),
};

_VehicleRef _$VehicleRefFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_VehicleRef', json, ($checkedConvert) {
      final val = _VehicleRef(
        brand: $checkedConvert('brand', (v) => v as String?),
        model: $checkedConvert('model', (v) => v as String?),
        color: $checkedConvert('color', (v) => v as String?),
        plate: $checkedConvert('plate', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$VehicleRefToJson(_VehicleRef instance) =>
    <String, dynamic>{
      'brand': instance.brand,
      'model': instance.model,
      'color': instance.color,
      'plate': instance.plate,
    };

_VehicleTypeRef _$VehicleTypeRefFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_VehicleTypeRef', json, ($checkedConvert) {
      final val = _VehicleTypeRef(
        id: $checkedConvert('id', (v) => const IntFromJson().fromJson(v)),
        nameAr: $checkedConvert('name_ar', (v) => v as String? ?? ''),
        seatsCount: $checkedConvert(
          'seats_count',
          (v) => v == null ? 4 : const IntFromJson().fromJson(v),
        ),
      );
      return val;
    }, fieldKeyMap: const {'nameAr': 'name_ar', 'seatsCount': 'seats_count'});

Map<String, dynamic> _$VehicleTypeRefToJson(_VehicleTypeRef instance) =>
    <String, dynamic>{
      'id': const IntFromJson().toJson(instance.id),
      'name_ar': instance.nameAr,
      'seats_count': const IntFromJson().toJson(instance.seatsCount),
    };

_TierRef _$TierRefFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_TierRef', json, ($checkedConvert) {
      final val = _TierRef(
        id: $checkedConvert('id', (v) => const IntFromJson().fromJson(v)),
        nameAr: $checkedConvert('name_ar', (v) => v as String),
      );
      return val;
    }, fieldKeyMap: const {'nameAr': 'name_ar'});

Map<String, dynamic> _$TierRefToJson(_TierRef instance) => <String, dynamic>{
  'id': const IntFromJson().toJson(instance.id),
  'name_ar': instance.nameAr,
};
