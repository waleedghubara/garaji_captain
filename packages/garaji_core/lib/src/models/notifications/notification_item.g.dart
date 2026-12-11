// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_item.dart';

_NotificationItem _$NotificationItemFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_NotificationItem', json, ($checkedConvert) {
      final val = _NotificationItem(
        id: $checkedConvert('id', (v) => const IntFromJson().fromJson(v)),
        type: $checkedConvert('type', (v) => v as String),
        title: $checkedConvert('title', (v) => v as String),
        body: $checkedConvert('body', (v) => v as String?),
        data: $checkedConvert(
          'data',
          (v) => v == null
              ? const <String, dynamic>{}
              : const _DataFromJson().fromJson(v),
        ),
        isRead: $checkedConvert(
          'is_read',
          (v) => v == null ? false : const BoolFromJson().fromJson(v),
        ),
        createdAt: $checkedConvert(
          'created_at',
          (v) => const DateTimeIsoConverter().fromJson(v),
        ),
      );
      return val;
    }, fieldKeyMap: const {'isRead': 'is_read', 'createdAt': 'created_at'});

Map<String, dynamic> _$NotificationItemToJson(_NotificationItem instance) =>
    <String, dynamic>{
      'id': const IntFromJson().toJson(instance.id),
      'type': instance.type,
      'title': instance.title,
      'body': instance.body,
      'data': const _DataFromJson().toJson(instance.data),
      'is_read': const BoolFromJson().toJson(instance.isRead),
      'created_at': const DateTimeIsoConverter().toJson(instance.createdAt),
    };
