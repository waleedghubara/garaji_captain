import 'package:freezed_annotation/freezed_annotation.dart';

import '../common/converters.dart';

part 'notification_item.freezed.dart';
part 'notification_item.g.dart';

@freezed
abstract class NotificationItem with _$NotificationItem {
  const factory NotificationItem({
    @IntFromJson() required int id,
    required String type,
    required String title,
    String? body,
    @_DataFromJson() @Default(<String, dynamic>{}) Map<String, dynamic> data,
    @BoolFromJson() @Default(false) bool isRead,
    @DateTimeIsoConverter() required DateTime createdAt,
  }) = _NotificationItem;

  factory NotificationItem.fromJson(Map<String, dynamic> json) =>
      _$NotificationItemFromJson(json);

  const NotificationItem._();

  Map<String, String> get pushData =>
      data.map((key, value) => MapEntry(key, '${value ?? ''}'));
}

class _DataFromJson implements JsonConverter<Map<String, dynamic>, Object?> {
  const _DataFromJson();

  @override
  Map<String, dynamic> fromJson(Object? json) =>
      json is Map ? Map<String, dynamic>.from(json) : <String, dynamic>{};

  @override
  Object? toJson(Map<String, dynamic> object) => object;
}
