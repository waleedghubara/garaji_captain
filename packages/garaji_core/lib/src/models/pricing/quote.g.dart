// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quote.dart';

_RideOptions _$RideOptionsFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_RideOptions',
  json,
  ($checkedConvert) {
    final val = _RideOptions(
      roundTrip: $checkedConvert(
        'round_trip',
        (v) => v == null ? false : const BoolFromJson().fromJson(v),
      ),
      cityHours: $checkedConvert(
        'city_hours',
        (v) => v == null ? 0 : const IntFromJson().fromJson(v),
      ),
      waitingHours: $checkedConvert(
        'waiting_hours',
        (v) => v == null ? 0 : const IntFromJson().fromJson(v),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'roundTrip': 'round_trip',
    'cityHours': 'city_hours',
    'waitingHours': 'waiting_hours',
  },
);

Map<String, dynamic> _$RideOptionsToJson(_RideOptions instance) =>
    <String, dynamic>{
      'round_trip': const BoolFromJson().toJson(instance.roundTrip),
      'city_hours': const IntFromJson().toJson(instance.cityHours),
      'waiting_hours': const IntFromJson().toJson(instance.waitingHours),
    };

_QuoteClass _$QuoteClassFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_QuoteClass',
  json,
  ($checkedConvert) {
    final val = _QuoteClass(
      vehicleTypeId: $checkedConvert(
        'vehicle_type_id',
        (v) => const IntFromJson().fromJson(v),
      ),
      nameAr: $checkedConvert('name_ar', (v) => v as String),
      seatsCount: $checkedConvert(
        'seats_count',
        (v) => v == null ? 4 : const IntFromJson().fromJson(v),
      ),
      icon: $checkedConvert('icon', (v) => v as String?),
      imageUrl: $checkedConvert('image_url', (v) => v as String?),
      basePrice: $checkedConvert(
        'base_price',
        (v) => const IntFromJson().fromJson(v),
      ),
      seatPrice: $checkedConvert(
        'seat_price',
        (v) => const IntFromJson().fromJson(v),
      ),
      frontSeatPrice: $checkedConvert(
        'front_seat_price',
        (v) => v == null ? 0 : const IntFromJson().fromJson(v),
      ),
      isDefault: $checkedConvert(
        'is_default',
        (v) => v == null ? false : const BoolFromJson().fromJson(v),
      ),
      optionsBreakdown: $checkedConvert(
        'options_breakdown',
        (v) =>
            (v as List<dynamic>?)
                ?.map((e) => PriceLine.fromJson(e as Map<String, dynamic>))
                .toList() ??
            const <PriceLine>[],
      ),
      total: $checkedConvert('total', (v) => const IntFromJson().fromJson(v)),
      tiers: $checkedConvert(
        'tiers',
        (v) =>
            (v as List<dynamic>?)
                ?.map((e) => QuoteTier.fromJson(e as Map<String, dynamic>))
                .toList() ??
            const <QuoteTier>[],
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'vehicleTypeId': 'vehicle_type_id',
    'nameAr': 'name_ar',
    'seatsCount': 'seats_count',
    'imageUrl': 'image_url',
    'basePrice': 'base_price',
    'seatPrice': 'seat_price',
    'frontSeatPrice': 'front_seat_price',
    'isDefault': 'is_default',
    'optionsBreakdown': 'options_breakdown',
  },
);

Map<String, dynamic> _$QuoteClassToJson(_QuoteClass instance) =>
    <String, dynamic>{
      'vehicle_type_id': const IntFromJson().toJson(instance.vehicleTypeId),
      'name_ar': instance.nameAr,
      'seats_count': const IntFromJson().toJson(instance.seatsCount),
      'icon': instance.icon,
      'image_url': instance.imageUrl,
      'base_price': const IntFromJson().toJson(instance.basePrice),
      'seat_price': const IntFromJson().toJson(instance.seatPrice),
      'front_seat_price': const IntFromJson().toJson(instance.frontSeatPrice),
      'is_default': const BoolFromJson().toJson(instance.isDefault),
      'options_breakdown': instance.optionsBreakdown
          .map((e) => e.toJson())
          .toList(),
      'total': const IntFromJson().toJson(instance.total),
      'tiers': instance.tiers.map((e) => e.toJson()).toList(),
    };

_QuoteTier _$QuoteTierFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_QuoteTier',
  json,
  ($checkedConvert) {
    final val = _QuoteTier(
      tierId: $checkedConvert(
        'tier_id',
        (v) => const IntFromJson().fromJson(v),
      ),
      nameAr: $checkedConvert('name_ar', (v) => v as String),
      descriptionAr: $checkedConvert('description_ar', (v) => v as String?),
      pricePercent: $checkedConvert(
        'price_percent',
        (v) => v == null ? 0 : const IntFromJson().fromJson(v),
      ),
      basePrice: $checkedConvert(
        'base_price',
        (v) => const IntFromJson().fromJson(v),
      ),
      seatPrice: $checkedConvert(
        'seat_price',
        (v) => const IntFromJson().fromJson(v),
      ),
      frontSeatPrice: $checkedConvert(
        'front_seat_price',
        (v) => v == null ? 0 : const IntFromJson().fromJson(v),
      ),
      total: $checkedConvert('total', (v) => const IntFromJson().fromJson(v)),
      isDefault: $checkedConvert(
        'is_default',
        (v) => v == null ? false : const BoolFromJson().fromJson(v),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'tierId': 'tier_id',
    'nameAr': 'name_ar',
    'descriptionAr': 'description_ar',
    'pricePercent': 'price_percent',
    'basePrice': 'base_price',
    'seatPrice': 'seat_price',
    'frontSeatPrice': 'front_seat_price',
    'isDefault': 'is_default',
  },
);

Map<String, dynamic> _$QuoteTierToJson(_QuoteTier instance) =>
    <String, dynamic>{
      'tier_id': const IntFromJson().toJson(instance.tierId),
      'name_ar': instance.nameAr,
      'description_ar': instance.descriptionAr,
      'price_percent': const IntFromJson().toJson(instance.pricePercent),
      'base_price': const IntFromJson().toJson(instance.basePrice),
      'seat_price': const IntFromJson().toJson(instance.seatPrice),
      'front_seat_price': const IntFromJson().toJson(instance.frontSeatPrice),
      'total': const IntFromJson().toJson(instance.total),
      'is_default': const BoolFromJson().toJson(instance.isDefault),
    };

_Quote _$QuoteFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_Quote',
  json,
  ($checkedConvert) {
    final val = _Quote(
      quoteId: $checkedConvert('quote_id', (v) => v as String),
      expiresAt: $checkedConvert(
        'expires_at',
        (v) => const DateTimeIsoConverter().fromJson(v),
      ),
      fromGovernorate: $checkedConvert(
        'from_governorate',
        (v) => GovernorateRef.fromJson(v as Map<String, dynamic>),
      ),
      toGovernorate: $checkedConvert(
        'to_governorate',
        (v) => GovernorateRef.fromJson(v as Map<String, dynamic>),
      ),
      route: $checkedConvert(
        'route',
        (v) => v == null ? null : RouteInfo.fromJson(v as Map<String, dynamic>),
      ),
      frontSeat: $checkedConvert(
        'front_seat',
        (v) => v == null ? false : const BoolFromJson().fromJson(v),
      ),
      classes: $checkedConvert(
        'classes',
        (v) =>
            (v as List<dynamic>?)
                ?.map((e) => QuoteClass.fromJson(e as Map<String, dynamic>))
                .toList() ??
            const <QuoteClass>[],
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'quoteId': 'quote_id',
    'expiresAt': 'expires_at',
    'fromGovernorate': 'from_governorate',
    'toGovernorate': 'to_governorate',
    'frontSeat': 'front_seat',
  },
);

Map<String, dynamic> _$QuoteToJson(_Quote instance) => <String, dynamic>{
  'quote_id': instance.quoteId,
  'expires_at': const DateTimeIsoConverter().toJson(instance.expiresAt),
  'from_governorate': instance.fromGovernorate.toJson(),
  'to_governorate': instance.toGovernorate.toJson(),
  'route': instance.route?.toJson(),
  'front_seat': const BoolFromJson().toJson(instance.frontSeat),
  'classes': instance.classes.map((e) => e.toJson()).toList(),
};
