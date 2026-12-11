import 'package:freezed_annotation/freezed_annotation.dart';

import '../common/converters.dart';
import 'cancel_rules.dart';

export 'cancel_rules.dart';

part 'config.freezed.dart';
part 'config.g.dart';

@freezed
abstract class Governorate with _$Governorate {
  const factory Governorate({
    @IntFromJson() required int id,
    required String nameAr,
    @Default('') String nameEn,
    @NullableNumFromJson() double? centerLat,
    @NullableNumFromJson() double? centerLng,
    @BoolFromJson() @Default(true) bool isActive,
  }) = _Governorate;

  factory Governorate.fromJson(Map<String, dynamic> json) =>
      _$GovernorateFromJson(json);
}

@freezed
abstract class VehicleType with _$VehicleType {
  const factory VehicleType({
    @IntFromJson() required int id,
    required String nameAr,
    String? nameEn,
    @IntFromJson() @Default(4) int seatsCount,
    String? icon,
    String? imageUrl,
    @BoolFromJson() @Default(true) bool isActive,
  }) = _VehicleType;

  factory VehicleType.fromJson(Map<String, dynamic> json) =>
      _$VehicleTypeFromJson(json);

  const VehicleType._();

  int get maxBookableSeats => seatsCount > 1 ? seatsCount : 1;
}

@freezed
abstract class MapBounds with _$MapBounds {
  const factory MapBounds({
    @NumFromJson() required double south,
    @NumFromJson() required double west,
    @NumFromJson() required double north,
    @NumFromJson() required double east,
  }) = _MapBounds;

  factory MapBounds.fromJson(Map<String, dynamic> json) =>
      _$MapBoundsFromJson(json);
}

@freezed
abstract class MapConfig with _$MapConfig {
  const factory MapConfig({
    required String tileUrl,
    @Default('© OpenStreetMap contributors') String attribution,
    @IntFromJson() @Default(5) int minZoom,
    @IntFromJson() @Default(18) int maxZoom,
    MapBounds? iraqBounds,
  }) = _MapConfig;

  factory MapConfig.fromJson(Map<String, dynamic> json) =>
      _$MapConfigFromJson(json);
}

@freezed
abstract class FeatureFlags with _$FeatureFlags {
  const factory FeatureFlags({
    @BoolFromJson() @Default(false) bool mail,
    @BoolFromJson() @Default(true) bool chat,
    @BoolFromJson() @Default(true) bool scheduled,
  }) = _FeatureFlags;

  factory FeatureFlags.fromJson(Map<String, dynamic> json) =>
      _$FeatureFlagsFromJson(json);
}

@freezed
abstract class QuickReply with _$QuickReply {
  const factory QuickReply({
    required String key,
    required String textAr,
  }) = _QuickReply;

  factory QuickReply.fromJson(Map<String, dynamic> json) =>
      _$QuickReplyFromJson(json);
}

@freezed
abstract class QuickReplies with _$QuickReplies {
  const factory QuickReplies({
    @Default(<QuickReply>[]) List<QuickReply> rider,
    @Default(<QuickReply>[]) List<QuickReply> captain,
  }) = _QuickReplies;

  factory QuickReplies.fromJson(Map<String, dynamic> json) =>
      _$QuickRepliesFromJson(json);
}

@freezed
abstract class AppConfig with _$AppConfig {
  const factory AppConfig({
    @Default(<Governorate>[]) List<Governorate> governorates,
    @Default(<VehicleType>[]) List<VehicleType> vehicleTypes,
    required MapConfig map,
    @Default(<String, dynamic>{}) Map<String, dynamic> settings,
    @Default(FeatureFlags()) FeatureFlags features,
    @Default(QuickReplies()) QuickReplies quickReplies,
  }) = _AppConfig;

  factory AppConfig.fromJson(Map<String, dynamic> json) =>
      _$AppConfigFromJson(json);

  const AppConfig._();

  int settingInt(String key, int fallback) =>
      IntFromJson.asInt(settings[key]) ?? fallback;

  double settingDouble(String key, double fallback) =>
      NumFromJson.asDouble(settings[key]) ?? fallback;

  String settingString(String key, [String fallback = '']) {
    final value = settings[key];
    return value == null ? fallback : '$value';
  }

  bool settingBool(String key, bool fallback) =>
      BoolFromJson.asBool(settings[key]) ?? fallback;

  Governorate? governorateById(int? id) {
    if (id == null) return null;
    for (final g in governorates) {
      if (g.id == id) return g;
    }
    return null;
  }

  VehicleType? vehicleTypeById(int? id) {
    if (id == null) return null;
    for (final t in vehicleTypes) {
      if (t.id == id) return t;
    }
    return null;
  }

  int get waveSeconds => settingInt('dispatch.wave_seconds', 30);
  int get dispatchTimeoutSeconds =>
      settingInt('dispatch.total_timeout_seconds', 300);
  int get staleLocationSeconds =>
      settingInt('dispatch.stale_location_seconds', 180);
  int get scheduledBroadcastHours =>
      settingInt('dispatch.scheduled_broadcast_hours_before', 12);
  int get idleLocationIntervalSeconds =>
      settingInt('location.idle_interval_seconds', 15);
  int get idleLocationDistanceM => settingInt('location.idle_distance_m', 100);
  int get tripLocationIntervalSeconds =>
      settingInt('location.trip_interval_seconds', 5);
  int get scheduleMinLeadMinutes =>
      settingInt('scheduling.min_lead_minutes', 120);
  int get scheduleMaxDaysAhead => settingInt('scheduling.max_days_ahead', 30);
  int get waitingFreeHours => settingInt('pricing.waiting_free_hours', 2);
  int get seatRounding => settingInt('pricing.seat_rounding', 250);
  int get maxDebt => settingInt('wallet.max_debt', 20000);
  int get minWithdrawalAmount =>
      settingInt('wallet.min_withdrawal_amount', 50000);
  int get commissionRate => settingInt('commission.rate', 5);

  int get cancelRiderLimit => settingInt('cancel.rider_limit', 3);

  CancelRules get cancelRules => CancelRules.fromSettings(settings['cancel.rules']);
  int get cancelWindowDays => settingInt('cancel.window_days', 2);
  String get supportPhone => settingString('support_phone');
  String get supportWhatsapp => settingString('support_whatsapp');

  List<String> get waveRadii {
    final raw = settingString('dispatch.wave_radii_km', '5,15,40,governorate');
    return raw.split(',').map((s) => s.trim()).where((s) => s.isNotEmpty)
        .toList();
  }
}

@freezed
abstract class AppVersionInfo with _$AppVersionInfo {
  const factory AppVersionInfo({
    @BoolFromJson() @Default(false) bool needsUpdate,
    @BoolFromJson() @Default(false) bool isForceUpdate,
    LatestVersion? latest,
  }) = _AppVersionInfo;

  factory AppVersionInfo.fromJson(Map<String, dynamic> json) =>
      _$AppVersionInfoFromJson(json);
}

@freezed
abstract class LatestVersion with _$LatestVersion {
  const factory LatestVersion({
    required String versionName,
    String? releaseNotesAr,
    String? storeUrl,
    String? downloadUrl,
  }) = _LatestVersion;

  factory LatestVersion.fromJson(Map<String, dynamic> json) =>
      _$LatestVersionFromJson(json);
}

@freezed
abstract class HealthStatus with _$HealthStatus {
  const factory HealthStatus({
    @BoolFromJson() @Default(false) bool db,
    String? time,
    @Default('') String env,
  }) = _HealthStatus;

  factory HealthStatus.fromJson(Map<String, dynamic> json) =>
      _$HealthStatusFromJson(json);
}
