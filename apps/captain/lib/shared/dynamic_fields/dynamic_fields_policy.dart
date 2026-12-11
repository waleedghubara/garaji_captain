import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

import '../picked_image.dart';

final registrationFieldsProvider =
    FutureProvider.autoDispose.family<List<RegistrationField>, String>(
  (ref, scope) => ref.watch(authApiProvider).registrationFields(scope),
);

class DynamicFieldsPolicy {
  const DynamicFieldsPolicy._();

  static const int maxImageBytes = 5 * 1024 * 1024;

  static const String imageTooLarge = 'حجم الصورة أكبر من 5 م.ب — اختر صورة أصغر';

  static final RegExp _digits = RegExp(r'^[0-9]+$');
  static final RegExp _alphanumeric =
      RegExp(r'^[\p{L}\p{M}\p{N} \-/.]+$', unicode: true);
  static final RegExp _textOnly = RegExp(r'^[\p{L}\p{M} \-.]+$', unicode: true);

  static String missing(RegistrationField field) => switch (field.type) {
        RegistrationFieldType.image => 'أرفق ${field.label}',
        RegistrationFieldType.select => 'اختر ${field.label}',
        RegistrationFieldType.date => 'حدّد ${field.label}',
        _ => 'أدخل ${field.label}',
      };

  static String normalise(RegistrationField field, String raw) {
    var value = ArabicDigits.toWestern(raw.trim()).replaceAll(RegExp(r'\s+'), ' ');
    if (field.type == RegistrationFieldType.number) {
      value = value.replaceAll(' ', '');
    }
    return value;
  }

  static String? check(RegistrationField field, String raw) {
    final value = normalise(field, raw);
    switch (field.type) {
      case RegistrationFieldType.date:
        return parseDate(value) == null ? 'صيغة التاريخ غير صالحة' : null;
      case RegistrationFieldType.select:
        return field.options.contains(value) ? null : 'اختر قيمةً من القائمة';
      case RegistrationFieldType.image:
        return null;
      case RegistrationFieldType.number ||
            RegistrationFieldType.alphanumeric ||
            RegistrationFieldType.text ||
            RegistrationFieldType.unknown:
        final max = field.maxLength;
        if (max != null && value.length > max) return 'الطول الأقصى $max حرفاً';
        return switch (field.type) {
          RegistrationFieldType.number =>
            _digits.hasMatch(value) ? null : 'أرقامٌ فقط',
          RegistrationFieldType.alphanumeric =>
            _alphanumeric.hasMatch(value) ? null : 'حروفٌ وأرقامٌ فقط',
          RegistrationFieldType.text =>
            _textOnly.hasMatch(value) ? null : 'حروفٌ فقط بلا أرقام',
          _ => null,
        };
    }
  }

  static Map<String, String> validate(
    List<RegistrationField> fields, {
    required Map<String, String> values,
    required Map<String, PickedImage> images,
    required bool creating,
    Map<String, String?> existing = const {},
    String Function(RegistrationField field)? missingMessage,
  }) {
    final errors = <String, String>{};
    for (final field in fields) {
      final saved = (existing[field.key] ?? '').trim().isNotEmpty;
      final mustHave = field.required && creating;

      if (field.type == RegistrationFieldType.image) {
        final picked = images[field.key];
        if (picked == null) {
          if (mustHave) errors[field.key] = (missingMessage ?? missing)(field);
        } else if (picked.sizeBytes > maxImageBytes) {
          errors[field.key] = imageTooLarge;
        }
        continue;
      }

      final text = (values[field.key] ?? '').trim();
      if (text.isEmpty) {
        if (mustHave) {
          errors[field.key] = (missingMessage ?? missing)(field);
        } else if (!creating && saved) {
          errors[field.key] = 'لا يمكن مسح ${field.label} — يمكن تغييره فقط';
        }
        continue;
      }
      final error = check(field, text);
      if (error != null) errors[field.key] = error;
    }
    return errors;
  }

  static Map<String, String> textValues(
    List<RegistrationField> fields,
    Map<String, String> values,
  ) =>
      {
        for (final field in fields)
          if (field.type != RegistrationFieldType.image &&
              (values[field.key] ?? '').trim().isNotEmpty)
            field.key: normalise(field, values[field.key]!),
      };

  static Map<String, String?> imagePaths(
    List<RegistrationField> fields,
    Map<String, PickedImage> images,
  ) =>
      {
        for (final field in fields)
          if (field.type == RegistrationFieldType.image && images[field.key] != null)
            field.key: images[field.key]!.path,
      };

  static Map<String, String> initialValues(
    List<RegistrationField> fields,
    Map<String, String?> existing,
  ) =>
      {
        for (final field in fields)
          if (field.type != RegistrationFieldType.image &&
              (existing[field.key] ?? '').trim().isNotEmpty)
            field.key: existing[field.key]!.trim(),
      };

  static String formatDate(DateTime date) {
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');
    return '${date.year}-$month-$day';
  }

  static DateTime? parseDate(String? raw) {
    final parts = (raw ?? '').trim().split('-');
    if (parts.length != 3) return null;
    final year = int.tryParse(parts[0]);
    final month = int.tryParse(parts[1]);
    final day = int.tryParse(parts[2]);
    if (year == null || month == null || day == null) return null;
    final date = DateTime(year, month, day);
    if (date.year != year || date.month != month || date.day != day) return null;
    return date;
  }

  static String displayDate(DateTime date) =>
      '${date.day} ${GarajiDates.monthsAr[date.month - 1]} ${date.year}';
}
