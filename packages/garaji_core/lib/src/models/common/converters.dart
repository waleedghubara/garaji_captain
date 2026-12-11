import 'package:json_annotation/json_annotation.dart';

class IntFromJson implements JsonConverter<int, Object?> {
  const IntFromJson();

  @override
  int fromJson(Object? json) => asInt(json) ?? 0;

  @override
  Object? toJson(int object) => object;

  static int? asInt(Object? value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is num) return value.round();
    if (value is String) {
      final trimmed = value.trim();
      return int.tryParse(trimmed) ?? double.tryParse(trimmed)?.round();
    }
    return null;
  }
}

class NullableIntFromJson implements JsonConverter<int?, Object?> {
  const NullableIntFromJson();

  @override
  int? fromJson(Object? json) => IntFromJson.asInt(json);

  @override
  Object? toJson(int? object) => object;
}

class NumFromJson implements JsonConverter<double, Object?> {
  const NumFromJson();

  @override
  double fromJson(Object? json) => asDouble(json) ?? 0;

  @override
  Object? toJson(double object) => object;

  static double? asDouble(Object? value) {
    if (value == null) return null;
    if (value is double) return value;
    if (value is num) return value.toDouble();
    if (value is String) return double.tryParse(value.trim());
    return null;
  }
}

class NullableNumFromJson implements JsonConverter<double?, Object?> {
  const NullableNumFromJson();

  @override
  double? fromJson(Object? json) => NumFromJson.asDouble(json);

  @override
  Object? toJson(double? object) => object;
}

class BoolFromJson implements JsonConverter<bool, Object?> {
  const BoolFromJson();

  @override
  bool fromJson(Object? json) => asBool(json) ?? false;

  @override
  Object? toJson(bool object) => object;

  static bool? asBool(Object? value) {
    if (value == null) return null;
    if (value is bool) return value;
    if (value is num) return value != 0;
    if (value is String) {
      final lower = value.trim().toLowerCase();
      if (lower == 'true' || lower == '1') return true;
      if (lower == 'false' || lower == '0' || lower.isEmpty) return false;
    }
    return null;
  }
}

class NullableBoolFromJson implements JsonConverter<bool?, Object?> {
  const NullableBoolFromJson();

  @override
  bool? fromJson(Object? json) => BoolFromJson.asBool(json);

  @override
  Object? toJson(bool? object) => object;
}

class DateTimeIsoConverter implements JsonConverter<DateTime, Object?> {
  const DateTimeIsoConverter();

  @override
  DateTime fromJson(Object? json) =>
      parse(json) ?? DateTime.fromMillisecondsSinceEpoch(0, isUtc: true);

  @override
  Object? toJson(DateTime object) => object.toUtc().toIso8601String();

  static DateTime? parse(Object? value) {
    if (value == null) return null;
    if (value is DateTime) return value.toUtc();
    if (value is int) {
      return DateTime.fromMillisecondsSinceEpoch(value * 1000, isUtc: true);
    }
    if (value is String && value.trim().isNotEmpty) {
      final normalized =
          value.contains('T') ? value : value.trim().replaceFirst(' ', 'T');
      return DateTime.tryParse(normalized)?.toUtc();
    }
    return null;
  }
}

class NullableDateTimeIsoConverter
    implements JsonConverter<DateTime?, Object?> {
  const NullableDateTimeIsoConverter();

  @override
  DateTime? fromJson(Object? json) => DateTimeIsoConverter.parse(json);

  @override
  Object? toJson(DateTime? object) => object?.toUtc().toIso8601String();
}
