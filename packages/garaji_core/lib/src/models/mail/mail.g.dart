// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mail.dart';

_MailQuote _$MailQuoteFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_MailQuote',
  json,
  ($checkedConvert) {
    final val = _MailQuote(
      price: $checkedConvert('price', (v) => const IntFromJson().fromJson(v)),
      fromGovernorate: $checkedConvert(
        'from_governorate',
        (v) => v == null
            ? null
            : GovernorateRef.fromJson(v as Map<String, dynamic>),
      ),
      toGovernorate: $checkedConvert(
        'to_governorate',
        (v) => v == null
            ? null
            : GovernorateRef.fromJson(v as Map<String, dynamic>),
      ),
      distanceKm: $checkedConvert(
        'distance_km',
        (v) => const NullableNumFromJson().fromJson(v),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'fromGovernorate': 'from_governorate',
    'toGovernorate': 'to_governorate',
    'distanceKm': 'distance_km',
  },
);

Map<String, dynamic> _$MailQuoteToJson(_MailQuote instance) =>
    <String, dynamic>{
      'price': const IntFromJson().toJson(instance.price),
      'from_governorate': instance.fromGovernorate?.toJson(),
      'to_governorate': instance.toGovernorate?.toJson(),
      'distance_km': const NullableNumFromJson().toJson(instance.distanceKm),
    };

_MailRequest _$MailRequestFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_MailRequest',
  json,
  ($checkedConvert) {
    final val = _MailRequest(
      id: $checkedConvert('id', (v) => const IntFromJson().fromJson(v)),
      status: $checkedConvert(
        'status',
        (v) => $enumDecode(
          _$MailStatusEnumMap,
          v,
          unknownValue: MailStatus.unknown,
        ),
      ),
      trackingStatus: $checkedConvert(
        'tracking_status',
        (v) => $enumDecodeNullable(
          _$MailTrackingStatusEnumMap,
          v,
          unknownValue: MailTrackingStatus.unknown,
        ),
      ),
      pickup: $checkedConvert(
        'pickup',
        (v) => RidePoint.fromJson(v as Map<String, dynamic>),
      ),
      dropoff: $checkedConvert(
        'dropoff',
        (v) => RidePoint.fromJson(v as Map<String, dynamic>),
      ),
      fromGovernorate: $checkedConvert(
        'from_governorate',
        (v) => v == null
            ? null
            : GovernorateRef.fromJson(v as Map<String, dynamic>),
      ),
      toGovernorate: $checkedConvert(
        'to_governorate',
        (v) => v == null
            ? null
            : GovernorateRef.fromJson(v as Map<String, dynamic>),
      ),
      mailType: $checkedConvert('mail_type', (v) => v as String? ?? ''),
      price: $checkedConvert('price', (v) => const IntFromJson().fromJson(v)),
      paymentMethod: $checkedConvert(
        'payment_method',
        (v) =>
            $enumDecodeNullable(
              _$PaymentMethodEnumMap,
              v,
              unknownValue: PaymentMethod.unknown,
            ) ??
            PaymentMethod.cash,
      ),
      paymentParty: $checkedConvert(
        'payment_party',
        (v) =>
            $enumDecodeNullable(
              _$PaymentPartyEnumMap,
              v,
              unknownValue: PaymentParty.unknown,
            ) ??
            PaymentParty.sender,
      ),
      receiverName: $checkedConvert('receiver_name', (v) => v as String? ?? ''),
      receiverPhone: $checkedConvert(
        'receiver_phone',
        (v) => v as String? ?? '',
      ),
      deliveryDate: $checkedConvert(
        'delivery_date',
        (v) => const NullableDateTimeIsoConverter().fromJson(v),
      ),
      notes: $checkedConvert('notes', (v) => v as String?),
      captain: $checkedConvert(
        'captain',
        (v) =>
            v == null ? null : CaptainRef.fromJson(v as Map<String, dynamic>),
      ),
      rider: $checkedConvert(
        'rider',
        (v) => v == null ? null : RiderRef.fromJson(v as Map<String, dynamic>),
      ),
      verificationCode: $checkedConvert(
        'verification_code',
        (v) => v as String?,
      ),
      commissionAmount: $checkedConvert(
        'commission_amount',
        (v) => const NullableIntFromJson().fromJson(v),
      ),
      captainEarnings: $checkedConvert(
        'captain_earnings',
        (v) => const NullableIntFromJson().fromJson(v),
      ),
      cancelledBy: $checkedConvert(
        'cancelled_by',
        (v) => $enumDecodeNullable(
          _$ActorTypeEnumMap,
          v,
          unknownValue: ActorType.unknown,
        ),
      ),
      createdAt: $checkedConvert(
        'created_at',
        (v) => const DateTimeIsoConverter().fromJson(v),
      ),
      acceptedAt: $checkedConvert(
        'accepted_at',
        (v) => const NullableDateTimeIsoConverter().fromJson(v),
      ),
      pickedUpAt: $checkedConvert(
        'picked_up_at',
        (v) => const NullableDateTimeIsoConverter().fromJson(v),
      ),
      deliveredAt: $checkedConvert(
        'delivered_at',
        (v) => const NullableDateTimeIsoConverter().fromJson(v),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'trackingStatus': 'tracking_status',
    'fromGovernorate': 'from_governorate',
    'toGovernorate': 'to_governorate',
    'mailType': 'mail_type',
    'paymentMethod': 'payment_method',
    'paymentParty': 'payment_party',
    'receiverName': 'receiver_name',
    'receiverPhone': 'receiver_phone',
    'deliveryDate': 'delivery_date',
    'verificationCode': 'verification_code',
    'commissionAmount': 'commission_amount',
    'captainEarnings': 'captain_earnings',
    'cancelledBy': 'cancelled_by',
    'createdAt': 'created_at',
    'acceptedAt': 'accepted_at',
    'pickedUpAt': 'picked_up_at',
    'deliveredAt': 'delivered_at',
  },
);

Map<String, dynamic> _$MailRequestToJson(_MailRequest instance) =>
    <String, dynamic>{
      'id': const IntFromJson().toJson(instance.id),
      'status': _$MailStatusEnumMap[instance.status]!,
      'tracking_status': _$MailTrackingStatusEnumMap[instance.trackingStatus],
      'pickup': instance.pickup.toJson(),
      'dropoff': instance.dropoff.toJson(),
      'from_governorate': instance.fromGovernorate?.toJson(),
      'to_governorate': instance.toGovernorate?.toJson(),
      'mail_type': instance.mailType,
      'price': const IntFromJson().toJson(instance.price),
      'payment_method': _$PaymentMethodEnumMap[instance.paymentMethod]!,
      'payment_party': _$PaymentPartyEnumMap[instance.paymentParty]!,
      'receiver_name': instance.receiverName,
      'receiver_phone': instance.receiverPhone,
      'delivery_date': const NullableDateTimeIsoConverter().toJson(
        instance.deliveryDate,
      ),
      'notes': instance.notes,
      'captain': instance.captain?.toJson(),
      'rider': instance.rider?.toJson(),
      'verification_code': instance.verificationCode,
      'commission_amount': const NullableIntFromJson().toJson(
        instance.commissionAmount,
      ),
      'captain_earnings': const NullableIntFromJson().toJson(
        instance.captainEarnings,
      ),
      'cancelled_by': _$ActorTypeEnumMap[instance.cancelledBy],
      'created_at': const DateTimeIsoConverter().toJson(instance.createdAt),
      'accepted_at': const NullableDateTimeIsoConverter().toJson(
        instance.acceptedAt,
      ),
      'picked_up_at': const NullableDateTimeIsoConverter().toJson(
        instance.pickedUpAt,
      ),
      'delivered_at': const NullableDateTimeIsoConverter().toJson(
        instance.deliveredAt,
      ),
    };

const _$MailStatusEnumMap = {
  MailStatus.pending: 'pending',
  MailStatus.accepted: 'accepted',
  MailStatus.pickedUp: 'picked_up',
  MailStatus.delivered: 'delivered',
  MailStatus.cancelled: 'cancelled',
  MailStatus.unknown: 'unknown',
};

const _$MailTrackingStatusEnumMap = {
  MailTrackingStatus.headingToPickup: 'heading_to_pickup',
  MailTrackingStatus.arrivedAtPickup: 'arrived_at_pickup',
  MailTrackingStatus.pickedUp: 'picked_up',
  MailTrackingStatus.headingToDelivery: 'heading_to_delivery',
  MailTrackingStatus.arrivedAtDelivery: 'arrived_at_delivery',
  MailTrackingStatus.unknown: 'unknown',
};

const _$PaymentMethodEnumMap = {
  PaymentMethod.cash: 'cash',
  PaymentMethod.wallet: 'wallet',
  PaymentMethod.unknown: 'unknown',
};

const _$PaymentPartyEnumMap = {
  PaymentParty.sender: 'sender',
  PaymentParty.receiver: 'receiver',
  PaymentParty.unknown: 'unknown',
};

const _$ActorTypeEnumMap = {
  ActorType.rider: 'rider',
  ActorType.captain: 'captain',
  ActorType.admin: 'admin',
  ActorType.system: 'system',
  ActorType.unknown: 'unknown',
};
