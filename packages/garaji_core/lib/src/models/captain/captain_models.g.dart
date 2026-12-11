// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'captain_models.dart';

_CaptainPresence _$CaptainPresenceFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_CaptainPresence',
      json,
      ($checkedConvert) {
        final val = _CaptainPresence(
          captainId: $checkedConvert(
            'captain_id',
            (v) => const IntFromJson().fromJson(v),
          ),
          mode: $checkedConvert(
            'mode',
            (v) =>
                $enumDecodeNullable(
                  _$CaptainModeEnumMap,
                  v,
                  unknownValue: CaptainMode.unknown,
                ) ??
                CaptainMode.offline,
          ),
          vehicleId: $checkedConvert(
            'vehicle_id',
            (v) => const NullableIntFromJson().fromJson(v),
          ),
          seatsFromGovernorateId: $checkedConvert(
            'seats_from_governorate_id',
            (v) => const NullableIntFromJson().fromJson(v),
          ),
          seatsToGovernorateId: $checkedConvert(
            'seats_to_governorate_id',
            (v) => const NullableIntFromJson().fromJson(v),
          ),
          seatsOffered: $checkedConvert(
            'seats_offered',
            (v) => const NullableIntFromJson().fromJson(v),
          ),
          frontSeatOffered: $checkedConvert(
            'front_seat_offered',
            (v) => const NullableBoolFromJson().fromJson(v),
          ),
          lat: $checkedConvert(
            'lat',
            (v) => const NullableNumFromJson().fromJson(v),
          ),
          lng: $checkedConvert(
            'lng',
            (v) => const NullableNumFromJson().fromJson(v),
          ),
          heading: $checkedConvert(
            'heading',
            (v) => const NullableNumFromJson().fromJson(v),
          ),
          locationUpdatedAt: $checkedConvert(
            'location_updated_at',
            (v) => const NullableDateTimeIsoConverter().fromJson(v),
          ),
          modeChangedAt: $checkedConvert(
            'mode_changed_at',
            (v) => const NullableDateTimeIsoConverter().fromJson(v),
          ),
          currentTripId: $checkedConvert(
            'current_trip_id',
            (v) => const NullableIntFromJson().fromJson(v),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'captainId': 'captain_id',
        'vehicleId': 'vehicle_id',
        'seatsFromGovernorateId': 'seats_from_governorate_id',
        'seatsToGovernorateId': 'seats_to_governorate_id',
        'seatsOffered': 'seats_offered',
        'frontSeatOffered': 'front_seat_offered',
        'locationUpdatedAt': 'location_updated_at',
        'modeChangedAt': 'mode_changed_at',
        'currentTripId': 'current_trip_id',
      },
    );

Map<String, dynamic> _$CaptainPresenceToJson(
  _CaptainPresence instance,
) => <String, dynamic>{
  'captain_id': const IntFromJson().toJson(instance.captainId),
  'mode': _$CaptainModeEnumMap[instance.mode]!,
  'vehicle_id': const NullableIntFromJson().toJson(instance.vehicleId),
  'seats_from_governorate_id': const NullableIntFromJson().toJson(
    instance.seatsFromGovernorateId,
  ),
  'seats_to_governorate_id': const NullableIntFromJson().toJson(
    instance.seatsToGovernorateId,
  ),
  'seats_offered': const NullableIntFromJson().toJson(instance.seatsOffered),
  'front_seat_offered': const NullableBoolFromJson().toJson(
    instance.frontSeatOffered,
  ),
  'lat': const NullableNumFromJson().toJson(instance.lat),
  'lng': const NullableNumFromJson().toJson(instance.lng),
  'heading': const NullableNumFromJson().toJson(instance.heading),
  'location_updated_at': const NullableDateTimeIsoConverter().toJson(
    instance.locationUpdatedAt,
  ),
  'mode_changed_at': const NullableDateTimeIsoConverter().toJson(
    instance.modeChangedAt,
  ),
  'current_trip_id': const NullableIntFromJson().toJson(instance.currentTripId),
};

const _$CaptainModeEnumMap = {
  CaptainMode.offline: 'offline',
  CaptainMode.fullCar: 'full_car',
  CaptainMode.seats: 'seats',
  CaptainMode.unknown: 'unknown',
};

_CaptainAccountState _$CaptainAccountStateFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_CaptainAccountState',
      json,
      ($checkedConvert) {
        final val = _CaptainAccountState(
          status: $checkedConvert(
            'status',
            (v) =>
                $enumDecodeNullable(
                  _$AccountStatusEnumMap,
                  v,
                  unknownValue: AccountStatus.unknown,
                ) ??
                AccountStatus.pending,
          ),
          isSuspended: $checkedConvert(
            'is_suspended',
            (v) => v == null ? false : const BoolFromJson().fromJson(v),
          ),
          walletBalance: $checkedConvert(
            'wallet_balance',
            (v) => v == null ? 0 : const NumFromJson().fromJson(v),
          ),
          isWalletLocked: $checkedConvert(
            'is_wallet_locked',
            (v) => v == null ? false : const BoolFromJson().fromJson(v),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'isSuspended': 'is_suspended',
        'walletBalance': 'wallet_balance',
        'isWalletLocked': 'is_wallet_locked',
      },
    );

Map<String, dynamic> _$CaptainAccountStateToJson(
  _CaptainAccountState instance,
) => <String, dynamic>{
  'status': _$AccountStatusEnumMap[instance.status]!,
  'is_suspended': const BoolFromJson().toJson(instance.isSuspended),
  'wallet_balance': const NumFromJson().toJson(instance.walletBalance),
  'is_wallet_locked': const BoolFromJson().toJson(instance.isWalletLocked),
};

const _$AccountStatusEnumMap = {
  AccountStatus.pending: 'pending',
  AccountStatus.approved: 'approved',
  AccountStatus.rejected: 'rejected',
  AccountStatus.unknown: 'unknown',
};

_CaptainStatus _$CaptainStatusFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_CaptainStatus',
      json,
      ($checkedConvert) {
        final val = _CaptainStatus(
          captainId: $checkedConvert(
            'captain_id',
            (v) => const IntFromJson().fromJson(v),
          ),
          mode: $checkedConvert(
            'mode',
            (v) =>
                $enumDecodeNullable(
                  _$CaptainModeEnumMap,
                  v,
                  unknownValue: CaptainMode.unknown,
                ) ??
                CaptainMode.offline,
          ),
          vehicleId: $checkedConvert(
            'vehicle_id',
            (v) => const NullableIntFromJson().fromJson(v),
          ),
          seatsFromGovernorateId: $checkedConvert(
            'seats_from_governorate_id',
            (v) => const NullableIntFromJson().fromJson(v),
          ),
          seatsToGovernorateId: $checkedConvert(
            'seats_to_governorate_id',
            (v) => const NullableIntFromJson().fromJson(v),
          ),
          seatsOffered: $checkedConvert(
            'seats_offered',
            (v) => const NullableIntFromJson().fromJson(v),
          ),
          frontSeatOffered: $checkedConvert(
            'front_seat_offered',
            (v) => const NullableBoolFromJson().fromJson(v),
          ),
          lat: $checkedConvert(
            'lat',
            (v) => const NullableNumFromJson().fromJson(v),
          ),
          lng: $checkedConvert(
            'lng',
            (v) => const NullableNumFromJson().fromJson(v),
          ),
          heading: $checkedConvert(
            'heading',
            (v) => const NullableNumFromJson().fromJson(v),
          ),
          locationUpdatedAt: $checkedConvert(
            'location_updated_at',
            (v) => const NullableDateTimeIsoConverter().fromJson(v),
          ),
          modeChangedAt: $checkedConvert(
            'mode_changed_at',
            (v) => const NullableDateTimeIsoConverter().fromJson(v),
          ),
          currentTripId: $checkedConvert(
            'current_trip_id',
            (v) => const NullableIntFromJson().fromJson(v),
          ),
          account: $checkedConvert(
            'account',
            (v) => v == null
                ? const CaptainAccountState()
                : CaptainAccountState.fromJson(v as Map<String, dynamic>),
          ),
          activeTripId: $checkedConvert(
            'active_trip_id',
            (v) => const NullableIntFromJson().fromJson(v),
          ),
          pendingOffers: $checkedConvert(
            'pending_offers',
            (v) => v == null ? 0 : const IntFromJson().fromJson(v),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'captainId': 'captain_id',
        'vehicleId': 'vehicle_id',
        'seatsFromGovernorateId': 'seats_from_governorate_id',
        'seatsToGovernorateId': 'seats_to_governorate_id',
        'seatsOffered': 'seats_offered',
        'frontSeatOffered': 'front_seat_offered',
        'locationUpdatedAt': 'location_updated_at',
        'modeChangedAt': 'mode_changed_at',
        'currentTripId': 'current_trip_id',
        'activeTripId': 'active_trip_id',
        'pendingOffers': 'pending_offers',
      },
    );

Map<String, dynamic> _$CaptainStatusToJson(
  _CaptainStatus instance,
) => <String, dynamic>{
  'captain_id': const IntFromJson().toJson(instance.captainId),
  'mode': _$CaptainModeEnumMap[instance.mode]!,
  'vehicle_id': const NullableIntFromJson().toJson(instance.vehicleId),
  'seats_from_governorate_id': const NullableIntFromJson().toJson(
    instance.seatsFromGovernorateId,
  ),
  'seats_to_governorate_id': const NullableIntFromJson().toJson(
    instance.seatsToGovernorateId,
  ),
  'seats_offered': const NullableIntFromJson().toJson(instance.seatsOffered),
  'front_seat_offered': const NullableBoolFromJson().toJson(
    instance.frontSeatOffered,
  ),
  'lat': const NullableNumFromJson().toJson(instance.lat),
  'lng': const NullableNumFromJson().toJson(instance.lng),
  'heading': const NullableNumFromJson().toJson(instance.heading),
  'location_updated_at': const NullableDateTimeIsoConverter().toJson(
    instance.locationUpdatedAt,
  ),
  'mode_changed_at': const NullableDateTimeIsoConverter().toJson(
    instance.modeChangedAt,
  ),
  'current_trip_id': const NullableIntFromJson().toJson(instance.currentTripId),
  'account': instance.account.toJson(),
  'active_trip_id': const NullableIntFromJson().toJson(instance.activeTripId),
  'pending_offers': const IntFromJson().toJson(instance.pendingOffers),
};

_SeatRoutePrice _$SeatRoutePriceFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_SeatRoutePrice',
      json,
      ($checkedConvert) {
        final val = _SeatRoutePrice(
          vehicleTypeId: $checkedConvert(
            'vehicle_type_id',
            (v) => const IntFromJson().fromJson(v),
          ),
          vehicleTypeNameAr: $checkedConvert(
            'vehicle_type_name_ar',
            (v) => v as String? ?? '',
          ),
          seatsCount: $checkedConvert(
            'seats_count',
            (v) => v == null ? 4 : const IntFromJson().fromJson(v),
          ),
          seatPrice: $checkedConvert(
            'seat_price',
            (v) => const IntFromJson().fromJson(v),
          ),
          frontSeatPrice: $checkedConvert(
            'front_seat_price',
            (v) => const IntFromJson().fromJson(v),
          ),
          frontSeatPercent: $checkedConvert(
            'front_seat_percent',
            (v) => v == null ? 0 : const NumFromJson().fromJson(v),
          ),
          tiers: $checkedConvert(
            'tiers',
            (v) =>
                (v as List<dynamic>?)
                    ?.map(
                      (e) => SeatTierPrice.fromJson(e as Map<String, dynamic>),
                    )
                    .toList() ??
                const <SeatTierPrice>[],
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'vehicleTypeId': 'vehicle_type_id',
        'vehicleTypeNameAr': 'vehicle_type_name_ar',
        'seatsCount': 'seats_count',
        'seatPrice': 'seat_price',
        'frontSeatPrice': 'front_seat_price',
        'frontSeatPercent': 'front_seat_percent',
      },
    );

Map<String, dynamic> _$SeatRoutePriceToJson(
  _SeatRoutePrice instance,
) => <String, dynamic>{
  'vehicle_type_id': const IntFromJson().toJson(instance.vehicleTypeId),
  'vehicle_type_name_ar': instance.vehicleTypeNameAr,
  'seats_count': const IntFromJson().toJson(instance.seatsCount),
  'seat_price': const IntFromJson().toJson(instance.seatPrice),
  'front_seat_price': const IntFromJson().toJson(instance.frontSeatPrice),
  'front_seat_percent': const NumFromJson().toJson(instance.frontSeatPercent),
  'tiers': instance.tiers.map((e) => e.toJson()).toList(),
};

_SeatTierPrice _$SeatTierPriceFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_SeatTierPrice',
      json,
      ($checkedConvert) {
        final val = _SeatTierPrice(
          tierId: $checkedConvert(
            'tier_id',
            (v) => const IntFromJson().fromJson(v),
          ),
          nameAr: $checkedConvert('name_ar', (v) => v as String),
          seatPrice: $checkedConvert(
            'seat_price',
            (v) => const IntFromJson().fromJson(v),
          ),
          frontSeatPrice: $checkedConvert(
            'front_seat_price',
            (v) => const IntFromJson().fromJson(v),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'tierId': 'tier_id',
        'nameAr': 'name_ar',
        'seatPrice': 'seat_price',
        'frontSeatPrice': 'front_seat_price',
      },
    );

Map<String, dynamic> _$SeatTierPriceToJson(_SeatTierPrice instance) =>
    <String, dynamic>{
      'tier_id': const IntFromJson().toJson(instance.tierId),
      'name_ar': instance.nameAr,
      'seat_price': const IntFromJson().toJson(instance.seatPrice),
      'front_seat_price': const IntFromJson().toJson(instance.frontSeatPrice),
    };

_LocationPoint _$LocationPointFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_LocationPoint', json, ($checkedConvert) {
      final val = _LocationPoint(
        lat: $checkedConvert('lat', (v) => const NumFromJson().fromJson(v)),
        lng: $checkedConvert('lng', (v) => const NumFromJson().fromJson(v)),
        heading: $checkedConvert(
          'heading',
          (v) => const NullableNumFromJson().fromJson(v),
        ),
        speed: $checkedConvert(
          'speed',
          (v) => const NullableNumFromJson().fromJson(v),
        ),
        accuracy: $checkedConvert(
          'accuracy',
          (v) => const NullableNumFromJson().fromJson(v),
        ),
        recordedAt: $checkedConvert(
          'recorded_at',
          (v) => const DateTimeIsoConverter().fromJson(v),
        ),
      );
      return val;
    }, fieldKeyMap: const {'recordedAt': 'recorded_at'});

Map<String, dynamic> _$LocationPointToJson(_LocationPoint instance) =>
    <String, dynamic>{
      'lat': const NumFromJson().toJson(instance.lat),
      'lng': const NumFromJson().toJson(instance.lng),
      'heading': const NullableNumFromJson().toJson(instance.heading),
      'speed': const NullableNumFromJson().toJson(instance.speed),
      'accuracy': const NullableNumFromJson().toJson(instance.accuracy),
      'recorded_at': const DateTimeIsoConverter().toJson(instance.recordedAt),
    };

_LocationAck _$LocationAckFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_LocationAck',
  json,
  ($checkedConvert) {
    final val = _LocationAck(
      accepted: $checkedConvert(
        'accepted',
        (v) => v == null ? 0 : const IntFromJson().fromJson(v),
      ),
      stale: $checkedConvert(
        'stale',
        (v) => v == null ? false : const BoolFromJson().fromJson(v),
      ),
      serverTime: $checkedConvert(
        'server_time',
        (v) => const NullableDateTimeIsoConverter().fromJson(v),
      ),
      mode: $checkedConvert(
        'mode',
        (v) =>
            $enumDecodeNullable(
              _$CaptainModeEnumMap,
              v,
              unknownValue: CaptainMode.unknown,
            ) ??
            CaptainMode.offline,
      ),
      currentTripId: $checkedConvert(
        'current_trip_id',
        (v) => const NullableIntFromJson().fromJson(v),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'serverTime': 'server_time',
    'currentTripId': 'current_trip_id',
  },
);

Map<String, dynamic> _$LocationAckToJson(
  _LocationAck instance,
) => <String, dynamic>{
  'accepted': const IntFromJson().toJson(instance.accepted),
  'stale': const BoolFromJson().toJson(instance.stale),
  'server_time': const NullableDateTimeIsoConverter().toJson(
    instance.serverTime,
  ),
  'mode': _$CaptainModeEnumMap[instance.mode]!,
  'current_trip_id': const NullableIntFromJson().toJson(instance.currentTripId),
};

_Offer _$OfferFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_Offer',
  json,
  ($checkedConvert) {
    final val = _Offer(
      offerId: $checkedConvert(
        'offer_id',
        (v) => const IntFromJson().fromJson(v),
      ),
      ride: $checkedConvert(
        'ride',
        (v) => Ride.fromJson(v as Map<String, dynamic>),
      ),
      wave: $checkedConvert(
        'wave',
        (v) => v == null ? 1 : const IntFromJson().fromJson(v),
      ),
      expiresAt: $checkedConvert(
        'expires_at',
        (v) => const DateTimeIsoConverter().fromJson(v),
      ),
      distanceM: $checkedConvert(
        'distance_m',
        (v) => const NullableIntFromJson().fromJson(v),
      ),
      price: $checkedConvert('price', (v) => const IntFromJson().fromJson(v)),
      commissionAmount: $checkedConvert(
        'commission_amount',
        (v) => const IntFromJson().fromJson(v),
      ),
      captainEarnings: $checkedConvert(
        'captain_earnings',
        (v) => const IntFromJson().fromJson(v),
      ),
      rider: $checkedConvert(
        'rider',
        (v) => v == null ? null : RiderRef.fromJson(v as Map<String, dynamic>),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'offerId': 'offer_id',
    'expiresAt': 'expires_at',
    'distanceM': 'distance_m',
    'commissionAmount': 'commission_amount',
    'captainEarnings': 'captain_earnings',
  },
);

Map<String, dynamic> _$OfferToJson(_Offer instance) => <String, dynamic>{
  'offer_id': const IntFromJson().toJson(instance.offerId),
  'ride': instance.ride.toJson(),
  'wave': const IntFromJson().toJson(instance.wave),
  'expires_at': const DateTimeIsoConverter().toJson(instance.expiresAt),
  'distance_m': const NullableIntFromJson().toJson(instance.distanceM),
  'price': const IntFromJson().toJson(instance.price),
  'commission_amount': const IntFromJson().toJson(instance.commissionAmount),
  'captain_earnings': const IntFromJson().toJson(instance.captainEarnings),
  'rider': instance.rider?.toJson(),
};

_TripRide _$TripRideFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_TripRide', json, ($checkedConvert) {
      final val = _TripRide(
        ride: $checkedConvert(
          'ride',
          (v) => Ride.fromJson(v as Map<String, dynamic>),
        ),
        rider: $checkedConvert(
          'rider',
          (v) =>
              v == null ? null : RiderRef.fromJson(v as Map<String, dynamic>),
        ),
        pickup: $checkedConvert(
          'pickup',
          (v) =>
              v == null ? null : RidePoint.fromJson(v as Map<String, dynamic>),
        ),
        pickupOrder: $checkedConvert(
          'pickup_order',
          (v) => const NullableIntFromJson().fromJson(v),
        ),
        status: $checkedConvert(
          'status',
          (v) => $enumDecode(
            _$RideStatusEnumMap,
            v,
            unknownValue: RideStatus.unknown,
          ),
        ),
      );
      return val;
    }, fieldKeyMap: const {'pickupOrder': 'pickup_order'});

Map<String, dynamic> _$TripRideToJson(_TripRide instance) => <String, dynamic>{
  'ride': instance.ride.toJson(),
  'rider': instance.rider?.toJson(),
  'pickup': instance.pickup?.toJson(),
  'pickup_order': const NullableIntFromJson().toJson(instance.pickupOrder),
  'status': _$RideStatusEnumMap[instance.status]!,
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

_CaptainTrip _$CaptainTripFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_CaptainTrip',
  json,
  ($checkedConvert) {
    final val = _CaptainTrip(
      id: $checkedConvert('id', (v) => const IntFromJson().fromJson(v)),
      status: $checkedConvert(
        'status',
        (v) => $enumDecode(
          _$TripStatusEnumMap,
          v,
          unknownValue: TripStatus.unknown,
        ),
      ),
      mode: $checkedConvert(
        'mode',
        (v) =>
            $enumDecodeNullable(
              _$TripModeEnumMap,
              v,
              unknownValue: TripMode.unknown,
            ) ??
            TripMode.fullCar,
      ),
      vehicle: $checkedConvert(
        'vehicle',
        (v) =>
            v == null ? null : TripVehicle.fromJson(v as Map<String, dynamic>),
      ),
      tier: $checkedConvert(
        'tier',
        (v) => v == null ? null : TierRef.fromJson(v as Map<String, dynamic>),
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
      seatsTotal: $checkedConvert(
        'seats_total',
        (v) => const NullableIntFromJson().fromJson(v),
      ),
      seatsTaken: $checkedConvert(
        'seats_taken',
        (v) => v == null ? 0 : const IntFromJson().fromJson(v),
      ),
      frontSeatOpen: $checkedConvert(
        'front_seat_open',
        (v) => v == null ? false : const BoolFromJson().fromJson(v),
      ),
      frontSeatTaken: $checkedConvert(
        'front_seat_taken',
        (v) => v == null ? false : const BoolFromJson().fromJson(v),
      ),
      scheduledAt: $checkedConvert(
        'scheduled_at',
        (v) => const NullableDateTimeIsoConverter().fromJson(v),
      ),
      departedAt: $checkedConvert(
        'departed_at',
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
      cashTotal: $checkedConvert(
        'cash_total',
        (v) => v == null ? 0 : const IntFromJson().fromJson(v),
      ),
      rides: $checkedConvert(
        'rides',
        (v) =>
            (v as List<dynamic>?)
                ?.map((e) => TripRide.fromJson(e as Map<String, dynamic>))
                .toList() ??
            const <TripRide>[],
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'fromGovernorate': 'from_governorate',
    'toGovernorate': 'to_governorate',
    'seatsTotal': 'seats_total',
    'seatsTaken': 'seats_taken',
    'frontSeatOpen': 'front_seat_open',
    'frontSeatTaken': 'front_seat_taken',
    'scheduledAt': 'scheduled_at',
    'departedAt': 'departed_at',
    'startedAt': 'started_at',
    'completedAt': 'completed_at',
    'cashTotal': 'cash_total',
  },
);

Map<String, dynamic> _$CaptainTripToJson(
  _CaptainTrip instance,
) => <String, dynamic>{
  'id': const IntFromJson().toJson(instance.id),
  'status': _$TripStatusEnumMap[instance.status]!,
  'mode': _$TripModeEnumMap[instance.mode]!,
  'vehicle': instance.vehicle?.toJson(),
  'tier': instance.tier?.toJson(),
  'from_governorate': instance.fromGovernorate?.toJson(),
  'to_governorate': instance.toGovernorate?.toJson(),
  'seats_total': const NullableIntFromJson().toJson(instance.seatsTotal),
  'seats_taken': const IntFromJson().toJson(instance.seatsTaken),
  'front_seat_open': const BoolFromJson().toJson(instance.frontSeatOpen),
  'front_seat_taken': const BoolFromJson().toJson(instance.frontSeatTaken),
  'scheduled_at': const NullableDateTimeIsoConverter().toJson(
    instance.scheduledAt,
  ),
  'departed_at': const NullableDateTimeIsoConverter().toJson(
    instance.departedAt,
  ),
  'started_at': const NullableDateTimeIsoConverter().toJson(instance.startedAt),
  'completed_at': const NullableDateTimeIsoConverter().toJson(
    instance.completedAt,
  ),
  'cash_total': const IntFromJson().toJson(instance.cashTotal),
  'rides': instance.rides.map((e) => e.toJson()).toList(),
};

const _$TripStatusEnumMap = {
  TripStatus.open: 'open',
  TripStatus.departed: 'departed',
  TripStatus.inProgress: 'in_progress',
  TripStatus.completed: 'completed',
  TripStatus.cancelled: 'cancelled',
  TripStatus.unknown: 'unknown',
};

const _$TripModeEnumMap = {
  TripMode.fullCar: 'full_car',
  TripMode.seat: 'seat',
  TripMode.unknown: 'unknown',
};

_TripVehicle _$TripVehicleFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_TripVehicle',
  json,
  ($checkedConvert) {
    final val = _TripVehicle(
      id: $checkedConvert('id', (v) => const NullableIntFromJson().fromJson(v)),
      brand: $checkedConvert('brand', (v) => v as String?),
      model: $checkedConvert('model', (v) => v as String?),
      plate: $checkedConvert('plate', (v) => v as String?),
      seatsCount: $checkedConvert(
        'seats_count',
        (v) => const NullableIntFromJson().fromJson(v),
      ),
    );
    return val;
  },
  fieldKeyMap: const {'seatsCount': 'seats_count'},
);

Map<String, dynamic> _$TripVehicleToJson(_TripVehicle instance) =>
    <String, dynamic>{
      'id': const NullableIntFromJson().toJson(instance.id),
      'brand': instance.brand,
      'model': instance.model,
      'plate': instance.plate,
      'seats_count': const NullableIntFromJson().toJson(instance.seatsCount),
    };

_StatsPoint _$StatsPointFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_StatsPoint', json, ($checkedConvert) {
      final val = _StatsPoint(
        date: $checkedConvert('date', (v) => v as String),
        earnings: $checkedConvert(
          'earnings',
          (v) => v == null ? 0 : const IntFromJson().fromJson(v),
        ),
        trips: $checkedConvert(
          'trips',
          (v) => v == null ? 0 : const IntFromJson().fromJson(v),
        ),
      );
      return val;
    });

Map<String, dynamic> _$StatsPointToJson(_StatsPoint instance) =>
    <String, dynamic>{
      'date': instance.date,
      'earnings': const IntFromJson().toJson(instance.earnings),
      'trips': const IntFromJson().toJson(instance.trips),
    };

_CaptainStats _$CaptainStatsFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_CaptainStats',
      json,
      ($checkedConvert) {
        final val = _CaptainStats(
          period: $checkedConvert('period', (v) => v as String? ?? 'week'),
          from: $checkedConvert('from', (v) => v as String?),
          to: $checkedConvert('to', (v) => v as String?),
          tripsTotal: $checkedConvert(
            'trips_total',
            (v) => v == null ? 0 : const IntFromJson().fromJson(v),
          ),
          tripsCompleted: $checkedConvert(
            'trips_completed',
            (v) => v == null ? 0 : const IntFromJson().fromJson(v),
          ),
          tripsCancelled: $checkedConvert(
            'trips_cancelled',
            (v) => v == null ? 0 : const IntFromJson().fromJson(v),
          ),
          earningsNet: $checkedConvert(
            'earnings_net',
            (v) => v == null ? 0 : const IntFromJson().fromJson(v),
          ),
          commissionTotal: $checkedConvert(
            'commission_total',
            (v) => v == null ? 0 : const IntFromJson().fromJson(v),
          ),
          mailTotal: $checkedConvert(
            'mail_total',
            (v) => v == null ? 0 : const IntFromJson().fromJson(v),
          ),
          mailEarnings: $checkedConvert(
            'mail_earnings',
            (v) => v == null ? 0 : const IntFromJson().fromJson(v),
          ),
          series: $checkedConvert(
            'series',
            (v) =>
                (v as List<dynamic>?)
                    ?.map((e) => StatsPoint.fromJson(e as Map<String, dynamic>))
                    .toList() ??
                const <StatsPoint>[],
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'tripsTotal': 'trips_total',
        'tripsCompleted': 'trips_completed',
        'tripsCancelled': 'trips_cancelled',
        'earningsNet': 'earnings_net',
        'commissionTotal': 'commission_total',
        'mailTotal': 'mail_total',
        'mailEarnings': 'mail_earnings',
      },
    );

Map<String, dynamic> _$CaptainStatsToJson(_CaptainStats instance) =>
    <String, dynamic>{
      'period': instance.period,
      'from': instance.from,
      'to': instance.to,
      'trips_total': const IntFromJson().toJson(instance.tripsTotal),
      'trips_completed': const IntFromJson().toJson(instance.tripsCompleted),
      'trips_cancelled': const IntFromJson().toJson(instance.tripsCancelled),
      'earnings_net': const IntFromJson().toJson(instance.earningsNet),
      'commission_total': const IntFromJson().toJson(instance.commissionTotal),
      'mail_total': const IntFromJson().toJson(instance.mailTotal),
      'mail_earnings': const IntFromJson().toJson(instance.mailEarnings),
      'series': instance.series.map((e) => e.toJson()).toList(),
    };

_Vehicle _$VehicleFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_Vehicle',
  json,
  ($checkedConvert) {
    final val = _Vehicle(
      id: $checkedConvert('id', (v) => const IntFromJson().fromJson(v)),
      brand: $checkedConvert('brand', (v) => v as String),
      model: $checkedConvert('model', (v) => v as String),
      year: $checkedConvert(
        'year',
        (v) => const NullableIntFromJson().fromJson(v),
      ),
      color: $checkedConvert('color', (v) => v as String?),
      plateNumber: $checkedConvert('plate_number', (v) => v as String),
      chassisNumber: $checkedConvert('chassis_number', (v) => v as String?),
      vehicleTypeId: $checkedConvert(
        'vehicle_type_id',
        (v) => const IntFromJson().fromJson(v),
      ),
      vehicleType: $checkedConvert(
        'vehicle_type',
        (v) => v == null
            ? null
            : VehicleTypeRef.fromJson(v as Map<String, dynamic>),
      ),
      seatsCount: $checkedConvert(
        'seats_count',
        (v) => const NullableIntFromJson().fromJson(v),
      ),
      status: $checkedConvert(
        'status',
        (v) =>
            $enumDecodeNullable(
              _$ApprovalStatusEnumMap,
              v,
              unknownValue: ApprovalStatus.unknown,
            ) ??
            ApprovalStatus.pending,
      ),
      adminNotes: $checkedConvert('admin_notes', (v) => v as String?),
      vehicleImage: $checkedConvert('vehicle_image', (v) => v as String?),
      registrationImage: $checkedConvert(
        'registration_image',
        (v) => v as String?,
      ),
      registrationImages: $checkedConvert(
        'registration_images',
        (v) =>
            (v as List<dynamic>?)?.map((e) => e as String).toList() ??
            const <String>[],
      ),
      insuranceImage: $checkedConvert('insurance_image', (v) => v as String?),
      insuranceExpiry: $checkedConvert('insurance_expiry', (v) => v as String?),
      isActive: $checkedConvert(
        'is_active',
        (v) => v == null ? true : const BoolFromJson().fromJson(v),
      ),
      isDefault: $checkedConvert(
        'is_default',
        (v) => v == null ? false : const BoolFromJson().fromJson(v),
      ),
      services: $checkedConvert(
        'services',
        (v) =>
            (v as List<dynamic>?)?.map((e) => e as String).toList() ??
            const <String>['full_car', 'seats', 'mail'],
      ),
      fieldValues: $checkedConvert(
        'field_values',
        (v) =>
            (v as Map<String, dynamic>?)?.map(
              (k, e) => MapEntry(k, e as String?),
            ) ??
            const <String, String?>{},
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'plateNumber': 'plate_number',
    'chassisNumber': 'chassis_number',
    'vehicleTypeId': 'vehicle_type_id',
    'vehicleType': 'vehicle_type',
    'seatsCount': 'seats_count',
    'adminNotes': 'admin_notes',
    'vehicleImage': 'vehicle_image',
    'registrationImage': 'registration_image',
    'registrationImages': 'registration_images',
    'insuranceImage': 'insurance_image',
    'insuranceExpiry': 'insurance_expiry',
    'isActive': 'is_active',
    'isDefault': 'is_default',
    'fieldValues': 'field_values',
  },
);

Map<String, dynamic> _$VehicleToJson(_Vehicle instance) => <String, dynamic>{
  'id': const IntFromJson().toJson(instance.id),
  'brand': instance.brand,
  'model': instance.model,
  'year': const NullableIntFromJson().toJson(instance.year),
  'color': instance.color,
  'plate_number': instance.plateNumber,
  'chassis_number': instance.chassisNumber,
  'vehicle_type_id': const IntFromJson().toJson(instance.vehicleTypeId),
  'vehicle_type': instance.vehicleType?.toJson(),
  'seats_count': const NullableIntFromJson().toJson(instance.seatsCount),
  'status': _$ApprovalStatusEnumMap[instance.status]!,
  'admin_notes': instance.adminNotes,
  'vehicle_image': instance.vehicleImage,
  'registration_image': instance.registrationImage,
  'registration_images': instance.registrationImages,
  'insurance_image': instance.insuranceImage,
  'insurance_expiry': instance.insuranceExpiry,
  'is_active': const BoolFromJson().toJson(instance.isActive),
  'is_default': const BoolFromJson().toJson(instance.isDefault),
  'services': instance.services,
  'field_values': instance.fieldValues,
};

const _$ApprovalStatusEnumMap = {
  ApprovalStatus.pending: 'pending',
  ApprovalStatus.approved: 'approved',
  ApprovalStatus.rejected: 'rejected',
  ApprovalStatus.unknown: 'unknown',
};
