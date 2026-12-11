import 'package:freezed_annotation/freezed_annotation.dart';

import '../common/converters.dart';
import '../enums/enums.dart';

part 'user.freezed.dart';
part 'user.g.dart';

@freezed
abstract class DeviceInfo with _$DeviceInfo {
  const factory DeviceInfo({
    required String deviceId,
    @JsonKey(unknownEnumValue: DevicePlatform.unknown)
    required DevicePlatform platform,
    String? fcmToken,
    String? appVersion,
  }) = _DeviceInfo;

  factory DeviceInfo.fromJson(Map<String, dynamic> json) =>
      _$DeviceInfoFromJson(json);
}

@freezed
abstract class Rider with _$Rider {
  const factory Rider({
    @IntFromJson() required int id,
    required String phone,
    @Default('') String name,
    String? email,
    String? profileImage,
    @NumFromJson() @Default(5) double rating,
    @IntFromJson() @Default(0) int totalRides,
    @NumFromJson() @Default(0) double walletBalance,
    @BoolFromJson() @Default(false) bool profileComplete,
    @BoolFromJson() @Default(false) bool isSuspended,
    String? suspensionReason,
    @NullableDateTimeIsoConverter() DateTime? createdAt,
  }) = _Rider;

  factory Rider.fromJson(Map<String, dynamic> json) => _$RiderFromJson(json);
}

@freezed
abstract class Captain with _$Captain {
  const factory Captain({
    @IntFromJson() required int id,
    required String phone,
    @Default('') String name,
    String? email,
    @JsonKey(unknownEnumValue: AccountStatus.unknown)
    @Default(AccountStatus.pending)
    AccountStatus status,
    String? rejectionReason,
    @BoolFromJson() @Default(false) bool isSuspended,
    String? suspensionReason,
    @NumFromJson() @Default(0) double walletBalance,
    @NumFromJson() @Default(5) double rating,
    @IntFromJson() @Default(0) int totalTrips,
    @NullableIntFromJson() int? defaultVehicleId,
    String? profileImage,
    String? licenseImage,
    String? idCardFront,
    String? idCardBack,
    String? nationalId,
    String? licenseNumber,
    @NullableDateTimeIsoConverter() DateTime? createdAt,
  }) = _Captain;

  factory Captain.fromJson(Map<String, dynamic> json) =>
      _$CaptainFromJson(json);

  const Captain._();

  bool get canGoOnline => status.isApproved && !isSuspended;

  bool get needsAccountScreen => !status.isApproved || isSuspended;
}

@freezed
abstract class AuthSession with _$AuthSession {
  const factory AuthSession({
    required String token,
    @JsonKey(unknownEnumValue: UserType.unknown) required UserType userType,
    @Default(<String, dynamic>{}) Map<String, dynamic> user,
    @BoolFromJson() @Default(false) bool isNew,
    @BoolFromJson() @Default(true) bool profileComplete,
  }) = _AuthSession;

  factory AuthSession.fromJson(Map<String, dynamic> json) =>
      _$AuthSessionFromJson(json);

  const AuthSession._();

  Rider? get rider =>
      userType == UserType.rider && user.isNotEmpty ? Rider.fromJson(user) : null;

  Captain? get captain => userType == UserType.captain && user.isNotEmpty
      ? Captain.fromJson(user)
      : null;
}
