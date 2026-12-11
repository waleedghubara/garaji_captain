// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'config.dart';

_Governorate _$GovernorateFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_Governorate',
  json,
  ($checkedConvert) {
    final val = _Governorate(
      id: $checkedConvert('id', (v) => const IntFromJson().fromJson(v)),
      nameAr: $checkedConvert('name_ar', (v) => v as String),
      nameEn: $checkedConvert('name_en', (v) => v as String? ?? ''),
      centerLat: $checkedConvert(
        'center_lat',
        (v) => const NullableNumFromJson().fromJson(v),
      ),
      centerLng: $checkedConvert(
        'center_lng',
        (v) => const NullableNumFromJson().fromJson(v),
      ),
      isActive: $checkedConvert(
        'is_active',
        (v) => v == null ? true : const BoolFromJson().fromJson(v),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'nameAr': 'name_ar',
    'nameEn': 'name_en',
    'centerLat': 'center_lat',
    'centerLng': 'center_lng',
    'isActive': 'is_active',
  },
);

Map<String, dynamic> _$GovernorateToJson(_Governorate instance) =>
    <String, dynamic>{
      'id': const IntFromJson().toJson(instance.id),
      'name_ar': instance.nameAr,
      'name_en': instance.nameEn,
      'center_lat': const NullableNumFromJson().toJson(instance.centerLat),
      'center_lng': const NullableNumFromJson().toJson(instance.centerLng),
      'is_active': const BoolFromJson().toJson(instance.isActive),
    };

_VehicleType _$VehicleTypeFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_VehicleType',
  json,
  ($checkedConvert) {
    final val = _VehicleType(
      id: $checkedConvert('id', (v) => const IntFromJson().fromJson(v)),
      nameAr: $checkedConvert('name_ar', (v) => v as String),
      nameEn: $checkedConvert('name_en', (v) => v as String?),
      seatsCount: $checkedConvert(
        'seats_count',
        (v) => v == null ? 4 : const IntFromJson().fromJson(v),
      ),
      icon: $checkedConvert('icon', (v) => v as String?),
      imageUrl: $checkedConvert('image_url', (v) => v as String?),
      isActive: $checkedConvert(
        'is_active',
        (v) => v == null ? true : const BoolFromJson().fromJson(v),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'nameAr': 'name_ar',
    'nameEn': 'name_en',
    'seatsCount': 'seats_count',
    'imageUrl': 'image_url',
    'isActive': 'is_active',
  },
);

Map<String, dynamic> _$VehicleTypeToJson(_VehicleType instance) =>
    <String, dynamic>{
      'id': const IntFromJson().toJson(instance.id),
      'name_ar': instance.nameAr,
      'name_en': instance.nameEn,
      'seats_count': const IntFromJson().toJson(instance.seatsCount),
      'icon': instance.icon,
      'image_url': instance.imageUrl,
      'is_active': const BoolFromJson().toJson(instance.isActive),
    };

_MapBounds _$MapBoundsFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_MapBounds', json, ($checkedConvert) {
      final val = _MapBounds(
        south: $checkedConvert('south', (v) => const NumFromJson().fromJson(v)),
        west: $checkedConvert('west', (v) => const NumFromJson().fromJson(v)),
        north: $checkedConvert('north', (v) => const NumFromJson().fromJson(v)),
        east: $checkedConvert('east', (v) => const NumFromJson().fromJson(v)),
      );
      return val;
    });

Map<String, dynamic> _$MapBoundsToJson(_MapBounds instance) =>
    <String, dynamic>{
      'south': const NumFromJson().toJson(instance.south),
      'west': const NumFromJson().toJson(instance.west),
      'north': const NumFromJson().toJson(instance.north),
      'east': const NumFromJson().toJson(instance.east),
    };

_MapConfig _$MapConfigFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_MapConfig',
  json,
  ($checkedConvert) {
    final val = _MapConfig(
      tileUrl: $checkedConvert('tile_url', (v) => v as String),
      attribution: $checkedConvert(
        'attribution',
        (v) => v as String? ?? '© OpenStreetMap contributors',
      ),
      minZoom: $checkedConvert(
        'min_zoom',
        (v) => v == null ? 5 : const IntFromJson().fromJson(v),
      ),
      maxZoom: $checkedConvert(
        'max_zoom',
        (v) => v == null ? 18 : const IntFromJson().fromJson(v),
      ),
      iraqBounds: $checkedConvert(
        'iraq_bounds',
        (v) => v == null ? null : MapBounds.fromJson(v as Map<String, dynamic>),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'tileUrl': 'tile_url',
    'minZoom': 'min_zoom',
    'maxZoom': 'max_zoom',
    'iraqBounds': 'iraq_bounds',
  },
);

Map<String, dynamic> _$MapConfigToJson(_MapConfig instance) =>
    <String, dynamic>{
      'tile_url': instance.tileUrl,
      'attribution': instance.attribution,
      'min_zoom': const IntFromJson().toJson(instance.minZoom),
      'max_zoom': const IntFromJson().toJson(instance.maxZoom),
      'iraq_bounds': instance.iraqBounds?.toJson(),
    };

_FeatureFlags _$FeatureFlagsFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_FeatureFlags', json, ($checkedConvert) {
      final val = _FeatureFlags(
        mail: $checkedConvert(
          'mail',
          (v) => v == null ? false : const BoolFromJson().fromJson(v),
        ),
        chat: $checkedConvert(
          'chat',
          (v) => v == null ? true : const BoolFromJson().fromJson(v),
        ),
        scheduled: $checkedConvert(
          'scheduled',
          (v) => v == null ? true : const BoolFromJson().fromJson(v),
        ),
      );
      return val;
    });

Map<String, dynamic> _$FeatureFlagsToJson(_FeatureFlags instance) =>
    <String, dynamic>{
      'mail': const BoolFromJson().toJson(instance.mail),
      'chat': const BoolFromJson().toJson(instance.chat),
      'scheduled': const BoolFromJson().toJson(instance.scheduled),
    };

_QuickReply _$QuickReplyFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_QuickReply', json, ($checkedConvert) {
      final val = _QuickReply(
        key: $checkedConvert('key', (v) => v as String),
        textAr: $checkedConvert('text_ar', (v) => v as String),
      );
      return val;
    }, fieldKeyMap: const {'textAr': 'text_ar'});

Map<String, dynamic> _$QuickReplyToJson(_QuickReply instance) =>
    <String, dynamic>{'key': instance.key, 'text_ar': instance.textAr};

_QuickReplies _$QuickRepliesFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_QuickReplies', json, ($checkedConvert) {
      final val = _QuickReplies(
        rider: $checkedConvert(
          'rider',
          (v) =>
              (v as List<dynamic>?)
                  ?.map((e) => QuickReply.fromJson(e as Map<String, dynamic>))
                  .toList() ??
              const <QuickReply>[],
        ),
        captain: $checkedConvert(
          'captain',
          (v) =>
              (v as List<dynamic>?)
                  ?.map((e) => QuickReply.fromJson(e as Map<String, dynamic>))
                  .toList() ??
              const <QuickReply>[],
        ),
      );
      return val;
    });

Map<String, dynamic> _$QuickRepliesToJson(_QuickReplies instance) =>
    <String, dynamic>{
      'rider': instance.rider.map((e) => e.toJson()).toList(),
      'captain': instance.captain.map((e) => e.toJson()).toList(),
    };

_AppConfig _$AppConfigFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_AppConfig',
  json,
  ($checkedConvert) {
    final val = _AppConfig(
      governorates: $checkedConvert(
        'governorates',
        (v) =>
            (v as List<dynamic>?)
                ?.map((e) => Governorate.fromJson(e as Map<String, dynamic>))
                .toList() ??
            const <Governorate>[],
      ),
      vehicleTypes: $checkedConvert(
        'vehicle_types',
        (v) =>
            (v as List<dynamic>?)
                ?.map((e) => VehicleType.fromJson(e as Map<String, dynamic>))
                .toList() ??
            const <VehicleType>[],
      ),
      map: $checkedConvert(
        'map',
        (v) => MapConfig.fromJson(v as Map<String, dynamic>),
      ),
      settings: $checkedConvert(
        'settings',
        (v) => v as Map<String, dynamic>? ?? const <String, dynamic>{},
      ),
      features: $checkedConvert(
        'features',
        (v) => v == null
            ? const FeatureFlags()
            : FeatureFlags.fromJson(v as Map<String, dynamic>),
      ),
      quickReplies: $checkedConvert(
        'quick_replies',
        (v) => v == null
            ? const QuickReplies()
            : QuickReplies.fromJson(v as Map<String, dynamic>),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'vehicleTypes': 'vehicle_types',
    'quickReplies': 'quick_replies',
  },
);

Map<String, dynamic> _$AppConfigToJson(_AppConfig instance) =>
    <String, dynamic>{
      'governorates': instance.governorates.map((e) => e.toJson()).toList(),
      'vehicle_types': instance.vehicleTypes.map((e) => e.toJson()).toList(),
      'map': instance.map.toJson(),
      'settings': instance.settings,
      'features': instance.features.toJson(),
      'quick_replies': instance.quickReplies.toJson(),
    };

_AppVersionInfo _$AppVersionInfoFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_AppVersionInfo',
      json,
      ($checkedConvert) {
        final val = _AppVersionInfo(
          needsUpdate: $checkedConvert(
            'needs_update',
            (v) => v == null ? false : const BoolFromJson().fromJson(v),
          ),
          isForceUpdate: $checkedConvert(
            'is_force_update',
            (v) => v == null ? false : const BoolFromJson().fromJson(v),
          ),
          latest: $checkedConvert(
            'latest',
            (v) => v == null
                ? null
                : LatestVersion.fromJson(v as Map<String, dynamic>),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'needsUpdate': 'needs_update',
        'isForceUpdate': 'is_force_update',
      },
    );

Map<String, dynamic> _$AppVersionInfoToJson(_AppVersionInfo instance) =>
    <String, dynamic>{
      'needs_update': const BoolFromJson().toJson(instance.needsUpdate),
      'is_force_update': const BoolFromJson().toJson(instance.isForceUpdate),
      'latest': instance.latest?.toJson(),
    };

_LatestVersion _$LatestVersionFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_LatestVersion',
      json,
      ($checkedConvert) {
        final val = _LatestVersion(
          versionName: $checkedConvert('version_name', (v) => v as String),
          releaseNotesAr: $checkedConvert(
            'release_notes_ar',
            (v) => v as String?,
          ),
          storeUrl: $checkedConvert('store_url', (v) => v as String?),
          downloadUrl: $checkedConvert('download_url', (v) => v as String?),
        );
        return val;
      },
      fieldKeyMap: const {
        'versionName': 'version_name',
        'releaseNotesAr': 'release_notes_ar',
        'storeUrl': 'store_url',
        'downloadUrl': 'download_url',
      },
    );

Map<String, dynamic> _$LatestVersionToJson(_LatestVersion instance) =>
    <String, dynamic>{
      'version_name': instance.versionName,
      'release_notes_ar': instance.releaseNotesAr,
      'store_url': instance.storeUrl,
      'download_url': instance.downloadUrl,
    };

_HealthStatus _$HealthStatusFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_HealthStatus', json, ($checkedConvert) {
      final val = _HealthStatus(
        db: $checkedConvert(
          'db',
          (v) => v == null ? false : const BoolFromJson().fromJson(v),
        ),
        time: $checkedConvert('time', (v) => v as String?),
        env: $checkedConvert('env', (v) => v as String? ?? ''),
      );
      return val;
    });

Map<String, dynamic> _$HealthStatusToJson(_HealthStatus instance) =>
    <String, dynamic>{
      'db': const BoolFromJson().toJson(instance.db),
      'time': instance.time,
      'env': instance.env,
    };
