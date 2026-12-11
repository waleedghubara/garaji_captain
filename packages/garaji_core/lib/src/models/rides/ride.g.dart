// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ride.dart';

_CaptainLocation _$CaptainLocationFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_CaptainLocation',
      json,
      ($checkedConvert) {
        final val = _CaptainLocation(
          lat: $checkedConvert('lat', (v) => const NumFromJson().fromJson(v)),
          lng: $checkedConvert('lng', (v) => const NumFromJson().fromJson(v)),
          heading: $checkedConvert(
            'heading',
            (v) => const NullableNumFromJson().fromJson(v),
          ),
          updatedAt: $checkedConvert(
            'updated_at',
            (v) => const DateTimeIsoConverter().fromJson(v),
          ),
          etaS: $checkedConvert(
            'eta_s',
            (v) => const NullableIntFromJson().fromJson(v),
          ),
          distanceM: $checkedConvert(
            'distance_m',
            (v) => const NullableIntFromJson().fromJson(v),
          ),
          trail: $checkedConvert(
            'trail',
            (v) =>
                (v as List<dynamic>?)
                    ?.map((e) => TrailPoint.fromJson(e as Map<String, dynamic>))
                    .toList() ??
                const <TrailPoint>[],
          ),
          snapped: $checkedConvert('snapped', (v) => v as bool? ?? false),
        );
        return val;
      },
      fieldKeyMap: const {
        'updatedAt': 'updated_at',
        'etaS': 'eta_s',
        'distanceM': 'distance_m',
      },
    );

Map<String, dynamic> _$CaptainLocationToJson(_CaptainLocation instance) =>
    <String, dynamic>{
      'lat': const NumFromJson().toJson(instance.lat),
      'lng': const NumFromJson().toJson(instance.lng),
      'heading': const NullableNumFromJson().toJson(instance.heading),
      'updated_at': const DateTimeIsoConverter().toJson(instance.updatedAt),
      'eta_s': const NullableIntFromJson().toJson(instance.etaS),
      'distance_m': const NullableIntFromJson().toJson(instance.distanceM),
      'trail': instance.trail.map((e) => e.toJson()).toList(),
      'snapped': instance.snapped,
    };

_TrailPoint _$TrailPointFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_TrailPoint', json, ($checkedConvert) {
      final val = _TrailPoint(
        lat: $checkedConvert('lat', (v) => const NumFromJson().fromJson(v)),
        lng: $checkedConvert('lng', (v) => const NumFromJson().fromJson(v)),
      );
      return val;
    });

Map<String, dynamic> _$TrailPointToJson(_TrailPoint instance) =>
    <String, dynamic>{
      'lat': const NumFromJson().toJson(instance.lat),
      'lng': const NumFromJson().toJson(instance.lng),
    };

_SeatTrip _$SeatTripFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_SeatTrip',
  json,
  ($checkedConvert) {
    final val = _SeatTrip(
      seatsTotal: $checkedConvert(
        'seats_total',
        (v) => const IntFromJson().fromJson(v),
      ),
      seatsTaken: $checkedConvert(
        'seats_taken',
        (v) => const IntFromJson().fromJson(v),
      ),
      status: $checkedConvert(
        'status',
        (v) =>
            $enumDecodeNullable(
              _$TripStatusEnumMap,
              v,
              unknownValue: TripStatus.unknown,
            ) ??
            TripStatus.open,
      ),
    );
    return val;
  },
  fieldKeyMap: const {'seatsTotal': 'seats_total', 'seatsTaken': 'seats_taken'},
);

Map<String, dynamic> _$SeatTripToJson(_SeatTrip instance) => <String, dynamic>{
  'seats_total': const IntFromJson().toJson(instance.seatsTotal),
  'seats_taken': const IntFromJson().toJson(instance.seatsTaken),
  'status': _$TripStatusEnumMap[instance.status]!,
};

const _$TripStatusEnumMap = {
  TripStatus.open: 'open',
  TripStatus.departed: 'departed',
  TripStatus.inProgress: 'in_progress',
  TripStatus.completed: 'completed',
  TripStatus.cancelled: 'cancelled',
  TripStatus.unknown: 'unknown',
};

_RideTimelineEntry _$RideTimelineEntryFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('_RideTimelineEntry', json, ($checkedConvert) {
  final val = _RideTimelineEntry(
    status: $checkedConvert(
      'status',
      (v) =>
          $enumDecode(_$RideStatusEnumMap, v, unknownValue: RideStatus.unknown),
    ),
    at: $checkedConvert('at', (v) => const DateTimeIsoConverter().fromJson(v)),
    actorType: $checkedConvert(
      'actor_type',
      (v) =>
          $enumDecodeNullable(
            _$ActorTypeEnumMap,
            v,
            unknownValue: ActorType.unknown,
          ) ??
          ActorType.system,
    ),
  );
  return val;
}, fieldKeyMap: const {'actorType': 'actor_type'});

Map<String, dynamic> _$RideTimelineEntryToJson(_RideTimelineEntry instance) =>
    <String, dynamic>{
      'status': _$RideStatusEnumMap[instance.status]!,
      'at': const DateTimeIsoConverter().toJson(instance.at),
      'actor_type': _$ActorTypeEnumMap[instance.actorType]!,
    };

const _$RideStatusEnumMap = {
  RideStatus.scheduled: 'scheduled',
  RideStatus.searching: 'searching',
  RideStatus.accepted: 'accepted',
  RideStatus.waitingDeparture: 'waiting_departure',
  RideStatus.headingTo: 'heading_to',
  RideStatus.arrived: 'arrived',
  RideStatus.onboard: 'onboard',
  RideStatus.inProgress: 'in_progress',
  RideStatus.completed: 'completed',
  RideStatus.expired: 'expired',
  RideStatus.cancelledByRider: 'cancelled_by_rider',
  RideStatus.cancelledByCaptain: 'cancelled_by_captain',
  RideStatus.cancelledByAdmin: 'cancelled_by_admin',
  RideStatus.noShow: 'no_show',
  RideStatus.unknown: 'unknown',
};

const _$ActorTypeEnumMap = {
  ActorType.rider: 'rider',
  ActorType.captain: 'captain',
  ActorType.admin: 'admin',
  ActorType.system: 'system',
  ActorType.unknown: 'unknown',
};

_Ride _$RideFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_Ride',
  json,
  ($checkedConvert) {
    final val = _Ride(
      id: $checkedConvert('id', (v) => const IntFromJson().fromJson(v)),
      status: $checkedConvert(
        'status',
        (v) => $enumDecode(
          _$RideStatusEnumMap,
          v,
          unknownValue: RideStatus.unknown,
        ),
      ),
      mode: $checkedConvert(
        'mode',
        (v) =>
            $enumDecodeNullable(
              _$RideModeEnumMap,
              v,
              unknownValue: RideMode.unknown,
            ) ??
            RideMode.fullCar,
      ),
      seats: $checkedConvert(
        'seats',
        (v) => v == null ? 1 : const IntFromJson().fromJson(v),
      ),
      frontSeat: $checkedConvert(
        'front_seat',
        (v) => v == null ? false : const BoolFromJson().fromJson(v),
      ),
      vehicleTypeId: $checkedConvert(
        'vehicle_type_id',
        (v) => const IntFromJson().fromJson(v),
      ),
      tier: $checkedConvert(
        'tier',
        (v) => v == null ? null : TierRef.fromJson(v as Map<String, dynamic>),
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
      scheduledAt: $checkedConvert(
        'scheduled_at',
        (v) => const NullableDateTimeIsoConverter().fromJson(v),
      ),
      options: $checkedConvert(
        'options',
        (v) => v == null
            ? const RideOptions()
            : RideOptions.fromJson(v as Map<String, dynamic>),
      ),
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
      paymentStatus: $checkedConvert(
        'payment_status',
        (v) =>
            $enumDecodeNullable(
              _$PaymentStatusEnumMap,
              v,
              unknownValue: PaymentStatus.unknown,
            ) ??
            PaymentStatus.pending,
      ),
      priceTotal: $checkedConvert(
        'price_total',
        (v) => const IntFromJson().fromJson(v),
      ),
      priceBreakdown: $checkedConvert(
        'price_breakdown',
        (v) =>
            (v as List<dynamic>?)
                ?.map((e) => PriceLine.fromJson(e as Map<String, dynamic>))
                .toList() ??
            const <PriceLine>[],
      ),
      route: $checkedConvert(
        'route',
        (v) => v == null ? null : RouteInfo.fromJson(v as Map<String, dynamic>),
      ),
      dispatchWave: $checkedConvert(
        'dispatch_wave',
        (v) => v == null ? 0 : const IntFromJson().fromJson(v),
      ),
      waveStartedAt: $checkedConvert(
        'wave_started_at',
        (v) => const NullableDateTimeIsoConverter().fromJson(v),
      ),
      expiresAt: $checkedConvert(
        'expires_at',
        (v) => const NullableDateTimeIsoConverter().fromJson(v),
      ),
      acceptedAt: $checkedConvert(
        'accepted_at',
        (v) => const NullableDateTimeIsoConverter().fromJson(v),
      ),
      headingAt: $checkedConvert(
        'heading_at',
        (v) => const NullableDateTimeIsoConverter().fromJson(v),
      ),
      arrivedAt: $checkedConvert(
        'arrived_at',
        (v) => const NullableDateTimeIsoConverter().fromJson(v),
      ),
      onboardAt: $checkedConvert(
        'onboard_at',
        (v) => const NullableDateTimeIsoConverter().fromJson(v),
      ),
      startedAt: $checkedConvert(
        'started_at',
        (v) => const NullableDateTimeIsoConverter().fromJson(v),
      ),
      completedAt: $checkedConvert(
        'completed_at',
        (v) => const NullableDateTimeIsoConverter().fromJson(v),
      ),
      cancelledAt: $checkedConvert(
        'cancelled_at',
        (v) => const NullableDateTimeIsoConverter().fromJson(v),
      ),
      cancelledBy: $checkedConvert(
        'cancelled_by',
        (v) => $enumDecodeNullable(
          _$ActorTypeEnumMap,
          v,
          unknownValue: ActorType.unknown,
        ),
      ),
      cancelReasonId: $checkedConvert(
        'cancel_reason_id',
        (v) => const NullableIntFromJson().fromJson(v),
      ),
      cancelNote: $checkedConvert('cancel_note', (v) => v as String?),
      notes: $checkedConvert('notes', (v) => v as String?),
      riderRating: $checkedConvert(
        'rider_rating',
        (v) => const NullableIntFromJson().fromJson(v),
      ),
      captainRating: $checkedConvert(
        'captain_rating',
        (v) => const NullableIntFromJson().fromJson(v),
      ),
      commissionAmount: $checkedConvert(
        'commission_amount',
        (v) => v == null ? 0 : const IntFromJson().fromJson(v),
      ),
      captain: $checkedConvert(
        'captain',
        (v) =>
            v == null ? null : CaptainRef.fromJson(v as Map<String, dynamic>),
      ),
      vehicle: $checkedConvert(
        'vehicle',
        (v) =>
            v == null ? null : VehicleRef.fromJson(v as Map<String, dynamic>),
      ),
      captainTripId: $checkedConvert(
        'captain_trip_id',
        (v) => const NullableIntFromJson().fromJson(v),
      ),
      rider: $checkedConvert(
        'rider',
        (v) => v == null ? null : RiderRef.fromJson(v as Map<String, dynamic>),
      ),
      captainLocation: $checkedConvert(
        'captain_location',
        (v) => v == null
            ? null
            : CaptainLocation.fromJson(v as Map<String, dynamic>),
      ),
      seatTrip: $checkedConvert(
        'seat_trip',
        (v) => v == null ? null : SeatTrip.fromJson(v as Map<String, dynamic>),
      ),
      timeline: $checkedConvert(
        'timeline',
        (v) =>
            (v as List<dynamic>?)
                ?.map(
                  (e) => RideTimelineEntry.fromJson(e as Map<String, dynamic>),
                )
                .toList() ??
            const <RideTimelineEntry>[],
      ),
      createdAt: $checkedConvert(
        'created_at',
        (v) => const DateTimeIsoConverter().fromJson(v),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'frontSeat': 'front_seat',
    'vehicleTypeId': 'vehicle_type_id',
    'fromGovernorate': 'from_governorate',
    'toGovernorate': 'to_governorate',
    'scheduledAt': 'scheduled_at',
    'paymentMethod': 'payment_method',
    'paymentStatus': 'payment_status',
    'priceTotal': 'price_total',
    'priceBreakdown': 'price_breakdown',
    'dispatchWave': 'dispatch_wave',
    'waveStartedAt': 'wave_started_at',
    'expiresAt': 'expires_at',
    'acceptedAt': 'accepted_at',
    'headingAt': 'heading_at',
    'arrivedAt': 'arrived_at',
    'onboardAt': 'onboard_at',
    'startedAt': 'started_at',
    'completedAt': 'completed_at',
    'cancelledAt': 'cancelled_at',
    'cancelledBy': 'cancelled_by',
    'cancelReasonId': 'cancel_reason_id',
    'cancelNote': 'cancel_note',
    'riderRating': 'rider_rating',
    'captainRating': 'captain_rating',
    'commissionAmount': 'commission_amount',
    'captainTripId': 'captain_trip_id',
    'captainLocation': 'captain_location',
    'seatTrip': 'seat_trip',
    'createdAt': 'created_at',
  },
);

Map<String, dynamic> _$RideToJson(_Ride instance) => <String, dynamic>{
  'id': const IntFromJson().toJson(instance.id),
  'status': _$RideStatusEnumMap[instance.status]!,
  'mode': _$RideModeEnumMap[instance.mode]!,
  'seats': const IntFromJson().toJson(instance.seats),
  'front_seat': const BoolFromJson().toJson(instance.frontSeat),
  'vehicle_type_id': const IntFromJson().toJson(instance.vehicleTypeId),
  'tier': instance.tier?.toJson(),
  'pickup': instance.pickup.toJson(),
  'dropoff': instance.dropoff.toJson(),
  'from_governorate': instance.fromGovernorate?.toJson(),
  'to_governorate': instance.toGovernorate?.toJson(),
  'scheduled_at': const NullableDateTimeIsoConverter().toJson(
    instance.scheduledAt,
  ),
  'options': instance.options.toJson(),
  'payment_method': _$PaymentMethodEnumMap[instance.paymentMethod]!,
  'payment_status': _$PaymentStatusEnumMap[instance.paymentStatus]!,
  'price_total': const IntFromJson().toJson(instance.priceTotal),
  'price_breakdown': instance.priceBreakdown.map((e) => e.toJson()).toList(),
  'route': instance.route?.toJson(),
  'dispatch_wave': const IntFromJson().toJson(instance.dispatchWave),
  'wave_started_at': const NullableDateTimeIsoConverter().toJson(
    instance.waveStartedAt,
  ),
  'expires_at': const NullableDateTimeIsoConverter().toJson(instance.expiresAt),
  'accepted_at': const NullableDateTimeIsoConverter().toJson(
    instance.acceptedAt,
  ),
  'heading_at': const NullableDateTimeIsoConverter().toJson(instance.headingAt),
  'arrived_at': const NullableDateTimeIsoConverter().toJson(instance.arrivedAt),
  'onboard_at': const NullableDateTimeIsoConverter().toJson(instance.onboardAt),
  'started_at': const NullableDateTimeIsoConverter().toJson(instance.startedAt),
  'completed_at': const NullableDateTimeIsoConverter().toJson(
    instance.completedAt,
  ),
  'cancelled_at': const NullableDateTimeIsoConverter().toJson(
    instance.cancelledAt,
  ),
  'cancelled_by': _$ActorTypeEnumMap[instance.cancelledBy],
  'cancel_reason_id': const NullableIntFromJson().toJson(
    instance.cancelReasonId,
  ),
  'cancel_note': instance.cancelNote,
  'notes': instance.notes,
  'rider_rating': const NullableIntFromJson().toJson(instance.riderRating),
  'captain_rating': const NullableIntFromJson().toJson(instance.captainRating),
  'commission_amount': const IntFromJson().toJson(instance.commissionAmount),
  'captain': instance.captain?.toJson(),
  'vehicle': instance.vehicle?.toJson(),
  'captain_trip_id': const NullableIntFromJson().toJson(instance.captainTripId),
  'rider': instance.rider?.toJson(),
  'captain_location': instance.captainLocation?.toJson(),
  'seat_trip': instance.seatTrip?.toJson(),
  'timeline': instance.timeline.map((e) => e.toJson()).toList(),
  'created_at': const DateTimeIsoConverter().toJson(instance.createdAt),
};

const _$RideModeEnumMap = {
  RideMode.fullCar: 'full_car',
  RideMode.seat: 'seat',
  RideMode.unknown: 'unknown',
};

const _$PaymentMethodEnumMap = {
  PaymentMethod.cash: 'cash',
  PaymentMethod.wallet: 'wallet',
  PaymentMethod.unknown: 'unknown',
};

const _$PaymentStatusEnumMap = {
  PaymentStatus.pending: 'pending',
  PaymentStatus.held: 'held',
  PaymentStatus.paid: 'paid',
  PaymentStatus.refunded: 'refunded',
  PaymentStatus.unknown: 'unknown',
};
