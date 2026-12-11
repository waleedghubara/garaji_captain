// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

_DeviceInfo _$DeviceInfoFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_DeviceInfo',
  json,
  ($checkedConvert) {
    final val = _DeviceInfo(
      deviceId: $checkedConvert('device_id', (v) => v as String),
      platform: $checkedConvert(
        'platform',
        (v) => $enumDecode(
          _$DevicePlatformEnumMap,
          v,
          unknownValue: DevicePlatform.unknown,
        ),
      ),
      fcmToken: $checkedConvert('fcm_token', (v) => v as String?),
      appVersion: $checkedConvert('app_version', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'deviceId': 'device_id',
    'fcmToken': 'fcm_token',
    'appVersion': 'app_version',
  },
);

Map<String, dynamic> _$DeviceInfoToJson(_DeviceInfo instance) =>
    <String, dynamic>{
      'device_id': instance.deviceId,
      'platform': _$DevicePlatformEnumMap[instance.platform]!,
      'fcm_token': instance.fcmToken,
      'app_version': instance.appVersion,
    };

const _$DevicePlatformEnumMap = {
  DevicePlatform.android: 'android',
  DevicePlatform.ios: 'ios',
  DevicePlatform.web: 'web',
  DevicePlatform.unknown: 'unknown',
};

_Rider _$RiderFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_Rider',
  json,
  ($checkedConvert) {
    final val = _Rider(
      id: $checkedConvert('id', (v) => const IntFromJson().fromJson(v)),
      phone: $checkedConvert('phone', (v) => v as String),
      name: $checkedConvert('name', (v) => v as String? ?? ''),
      email: $checkedConvert('email', (v) => v as String?),
      profileImage: $checkedConvert('profile_image', (v) => v as String?),
      rating: $checkedConvert(
        'rating',
        (v) => v == null ? 5 : const NumFromJson().fromJson(v),
      ),
      totalRides: $checkedConvert(
        'total_rides',
        (v) => v == null ? 0 : const IntFromJson().fromJson(v),
      ),
      walletBalance: $checkedConvert(
        'wallet_balance',
        (v) => v == null ? 0 : const NumFromJson().fromJson(v),
      ),
      profileComplete: $checkedConvert(
        'profile_complete',
        (v) => v == null ? false : const BoolFromJson().fromJson(v),
      ),
      isSuspended: $checkedConvert(
        'is_suspended',
        (v) => v == null ? false : const BoolFromJson().fromJson(v),
      ),
      suspensionReason: $checkedConvert(
        'suspension_reason',
        (v) => v as String?,
      ),
      createdAt: $checkedConvert(
        'created_at',
        (v) => const NullableDateTimeIsoConverter().fromJson(v),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'profileImage': 'profile_image',
    'totalRides': 'total_rides',
    'walletBalance': 'wallet_balance',
    'profileComplete': 'profile_complete',
    'isSuspended': 'is_suspended',
    'suspensionReason': 'suspension_reason',
    'createdAt': 'created_at',
  },
);

Map<String, dynamic> _$RiderToJson(_Rider instance) => <String, dynamic>{
  'id': const IntFromJson().toJson(instance.id),
  'phone': instance.phone,
  'name': instance.name,
  'email': instance.email,
  'profile_image': instance.profileImage,
  'rating': const NumFromJson().toJson(instance.rating),
  'total_rides': const IntFromJson().toJson(instance.totalRides),
  'wallet_balance': const NumFromJson().toJson(instance.walletBalance),
  'profile_complete': const BoolFromJson().toJson(instance.profileComplete),
  'is_suspended': const BoolFromJson().toJson(instance.isSuspended),
  'suspension_reason': instance.suspensionReason,
  'created_at': const NullableDateTimeIsoConverter().toJson(instance.createdAt),
};

_Captain _$CaptainFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_Captain',
  json,
  ($checkedConvert) {
    final val = _Captain(
      id: $checkedConvert('id', (v) => const IntFromJson().fromJson(v)),
      phone: $checkedConvert('phone', (v) => v as String),
      name: $checkedConvert('name', (v) => v as String? ?? ''),
      email: $checkedConvert('email', (v) => v as String?),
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
      rejectionReason: $checkedConvert('rejection_reason', (v) => v as String?),
      isSuspended: $checkedConvert(
        'is_suspended',
        (v) => v == null ? false : const BoolFromJson().fromJson(v),
      ),
      suspensionReason: $checkedConvert(
        'suspension_reason',
        (v) => v as String?,
      ),
      walletBalance: $checkedConvert(
        'wallet_balance',
        (v) => v == null ? 0 : const NumFromJson().fromJson(v),
      ),
      rating: $checkedConvert(
        'rating',
        (v) => v == null ? 5 : const NumFromJson().fromJson(v),
      ),
      totalTrips: $checkedConvert(
        'total_trips',
        (v) => v == null ? 0 : const IntFromJson().fromJson(v),
      ),
      defaultVehicleId: $checkedConvert(
        'default_vehicle_id',
        (v) => const NullableIntFromJson().fromJson(v),
      ),
      profileImage: $checkedConvert('profile_image', (v) => v as String?),
      licenseImage: $checkedConvert('license_image', (v) => v as String?),
      idCardFront: $checkedConvert('id_card_front', (v) => v as String?),
      idCardBack: $checkedConvert('id_card_back', (v) => v as String?),
      nationalId: $checkedConvert('national_id', (v) => v as String?),
      licenseNumber: $checkedConvert('license_number', (v) => v as String?),
      createdAt: $checkedConvert(
        'created_at',
        (v) => const NullableDateTimeIsoConverter().fromJson(v),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'rejectionReason': 'rejection_reason',
    'isSuspended': 'is_suspended',
    'suspensionReason': 'suspension_reason',
    'walletBalance': 'wallet_balance',
    'totalTrips': 'total_trips',
    'defaultVehicleId': 'default_vehicle_id',
    'profileImage': 'profile_image',
    'licenseImage': 'license_image',
    'idCardFront': 'id_card_front',
    'idCardBack': 'id_card_back',
    'nationalId': 'national_id',
    'licenseNumber': 'license_number',
    'createdAt': 'created_at',
  },
);

Map<String, dynamic> _$CaptainToJson(_Captain instance) => <String, dynamic>{
  'id': const IntFromJson().toJson(instance.id),
  'phone': instance.phone,
  'name': instance.name,
  'email': instance.email,
  'status': _$AccountStatusEnumMap[instance.status]!,
  'rejection_reason': instance.rejectionReason,
  'is_suspended': const BoolFromJson().toJson(instance.isSuspended),
  'suspension_reason': instance.suspensionReason,
  'wallet_balance': const NumFromJson().toJson(instance.walletBalance),
  'rating': const NumFromJson().toJson(instance.rating),
  'total_trips': const IntFromJson().toJson(instance.totalTrips),
  'default_vehicle_id': const NullableIntFromJson().toJson(
    instance.defaultVehicleId,
  ),
  'profile_image': instance.profileImage,
  'license_image': instance.licenseImage,
  'id_card_front': instance.idCardFront,
  'id_card_back': instance.idCardBack,
  'national_id': instance.nationalId,
  'license_number': instance.licenseNumber,
  'created_at': const NullableDateTimeIsoConverter().toJson(instance.createdAt),
};

const _$AccountStatusEnumMap = {
  AccountStatus.pending: 'pending',
  AccountStatus.approved: 'approved',
  AccountStatus.rejected: 'rejected',
  AccountStatus.unknown: 'unknown',
};

_AuthSession _$AuthSessionFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_AuthSession',
  json,
  ($checkedConvert) {
    final val = _AuthSession(
      token: $checkedConvert('token', (v) => v as String),
      userType: $checkedConvert(
        'user_type',
        (v) =>
            $enumDecode(_$UserTypeEnumMap, v, unknownValue: UserType.unknown),
      ),
      user: $checkedConvert(
        'user',
        (v) => v as Map<String, dynamic>? ?? const <String, dynamic>{},
      ),
      isNew: $checkedConvert(
        'is_new',
        (v) => v == null ? false : const BoolFromJson().fromJson(v),
      ),
      profileComplete: $checkedConvert(
        'profile_complete',
        (v) => v == null ? true : const BoolFromJson().fromJson(v),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'userType': 'user_type',
    'isNew': 'is_new',
    'profileComplete': 'profile_complete',
  },
);

Map<String, dynamic> _$AuthSessionToJson(_AuthSession instance) =>
    <String, dynamic>{
      'token': instance.token,
      'user_type': _$UserTypeEnumMap[instance.userType]!,
      'user': instance.user,
      'is_new': const BoolFromJson().toJson(instance.isNew),
      'profile_complete': const BoolFromJson().toJson(instance.profileComplete),
    };

const _$UserTypeEnumMap = {
  UserType.rider: 'rider',
  UserType.captain: 'captain',
  UserType.admin: 'admin',
  UserType.unknown: 'unknown',
};
