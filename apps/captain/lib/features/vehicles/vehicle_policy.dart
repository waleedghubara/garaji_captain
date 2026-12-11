import 'package:garaji_core/garaji_core.dart';

import '../../shared/dynamic_fields/dynamic_fields_policy.dart';
import '../../shared/picked_image.dart';

enum VehicleRejection {
  validation,

  notApproved,

  locked,

  notFound,

  network,
  other,
}

class VehicleDraft {
  const VehicleDraft({
    this.brand = '',
    this.model = '',
    this.year,
    this.color = '',
    this.plate = '',
    this.vehicleTypeId,
    this.fields = const [],
    this.values = const {},
    this.images = const {},
    this.existing = const {},
  });

  factory VehicleDraft.fromVehicle(
    Vehicle vehicle, {
    List<RegistrationField> fields = const [],
  }) =>
      VehicleDraft(
        brand: vehicle.brand.trim(),
        model: vehicle.model.trim(),
        year: vehicle.year,
        color: (vehicle.color ?? '').trim(),
        plate: vehicle.plateNumber.trim(),
        vehicleTypeId: vehicle.vehicleTypeId,
        fields: fields,
        values: DynamicFieldsPolicy.initialValues(fields, vehicle.fieldValues),
        existing: vehicle.fieldValues,
      );

  final String brand;
  final String model;
  final int? year;
  final String color;
  final String plate;
  final int? vehicleTypeId;

  final List<RegistrationField> fields;

  final Map<String, String> values;

  final Map<String, PickedImage> images;

  final Map<String, String?> existing;

  VehicleDraft copyWith({
    String? brand,
    String? model,
    int? Function()? year,
    String? color,
    String? plate,
    int? Function()? vehicleTypeId,
    List<RegistrationField>? fields,
    Map<String, String>? values,
    Map<String, PickedImage>? images,
  }) =>
      VehicleDraft(
        brand: brand ?? this.brand,
        model: model ?? this.model,
        year: year == null ? this.year : year(),
        color: color ?? this.color,
        plate: plate ?? this.plate,
        vehicleTypeId:
            vehicleTypeId == null ? this.vehicleTypeId : vehicleTypeId(),
        fields: fields ?? this.fields,
        values: values ?? this.values,
        images: images ?? this.images,
        existing: existing,
      );
}

class VehiclePolicy {
  const VehiclePolicy._();

  static const int minYear = 1990;
  static const int maxYear = 2035;

  static const int maxBrand = 50;
  static const int maxModel = 50;
  static const int maxColor = 30;
  static const int maxPlate = 30;

  static const int maxImageBytes = DynamicFieldsPolicy.maxImageBytes;

  static const int maxPatchImagesBytes = 11 * 1024 * 1024;

  static const Set<String> fixedFields = {
    'brand', 'model', 'year', 'color', 'plate_number', 'vehicle_type_id',
  };

  static bool isDisplayable(String field, List<RegistrationField> fields) =>
      fixedFields.contains(field) ||
      field == 'images' ||
      fields.any((f) => f.key == field);

  static const Set<String> reviewTriggers = {
    'plate_number',
    'vehicle_type_id',
  };

  static const Duration insuranceWarningWindow = Duration(days: 30);

  static const String deleteLockedMessage =
      'لا يمكن حذف مركبةٍ تعمل بها الآن — اقطع الاتصال أو أنهِ الرحلة أولاً';

  static const String nothingToUpdate = 'لا يوجد ما يُحدَّث';

  static Map<String, String> validate(
    VehicleDraft draft, {
    required bool creating,
  }) {
    final errors = <String, String>{};

    void text(String key, String value, {required int max,
        required String label,}) {
      final trimmed = value.trim();
      if (trimmed.isEmpty) {
        errors[key] = 'أدخل $label';
      } else if (trimmed.length > max) {
        errors[key] = 'الطول الأقصى $max حرفاً';
      }
    }

    text('brand', draft.brand, max: maxBrand, label: 'الشركة المصنعة');
    text('model', draft.model, max: maxModel, label: 'الطراز');
    text('color', draft.color, max: maxColor, label: 'اللون');
    text('plate_number', draft.plate, max: maxPlate, label: 'رقم اللوحة');

    final year = draft.year;
    if (year == null) {
      errors['year'] = 'أدخل سنة الصنع';
    } else if (year < minYear || year > maxYear) {
      errors['year'] = 'سنة الصنع بين $minYear و$maxYear';
    }

    if (draft.vehicleTypeId == null) {
      errors['vehicle_type_id'] = 'اختر نوع المركبة';
    }

    errors.addAll(
      DynamicFieldsPolicy.validate(
        draft.fields,
        values: draft.values,
        images: draft.images,
        creating: creating,
        existing: draft.existing,
      ),
    );

    if (!creating) {
      final total =
          draft.images.values.fold<int>(0, (sum, image) => sum + image.sizeBytes);
      if (total > maxPatchImagesBytes) {
        errors['images'] = 'حجم الصور معاً كبير — غيّر صورتين في المرّة';
      }
    }

    return errors;
  }

  static Map<String, Object?> fields(VehicleDraft draft) => {
        'brand': draft.brand.trim(),
        'model': draft.model.trim(),
        'year': draft.year,
        'color': draft.color.trim(),
        'plate_number': draft.plate.trim(),
        'vehicle_type_id': draft.vehicleTypeId,
        ...DynamicFieldsPolicy.textValues(draft.fields, draft.values),
      };

  static Map<String, Object?> changedFields(
    Vehicle original,
    VehicleDraft draft,
  ) {
    final next = fields(draft);
    final current = <String, Object?>{
      'brand': original.brand.trim(),
      'model': original.model.trim(),
      'year': original.year,
      'color': (original.color ?? '').trim(),
      'plate_number': original.plateNumber.trim(),
      'vehicle_type_id': original.vehicleTypeId,
    };

    final changed = <String, Object?>{};
    for (final entry in current.entries) {
      final value = next[entry.key];
      if (value == entry.value) continue;
      changed[entry.key] = value;
    }

    for (final field in draft.fields) {
      if (field.type == RegistrationFieldType.image) continue;
      final value = next[field.key];
      if (value == null) continue;
      final saved = DynamicFieldsPolicy.normalise(field, original.fieldValues[field.key] ?? '');
      if (value != saved) changed[field.key] = value;
    }
    return changed;
  }

  static Map<String, String?> imagePaths(VehicleDraft draft) => {
        for (final entry in draft.images.entries) entry.key: entry.value.path,
      };

  static bool returnsToReview({
    required Map<String, Object?> changed,
    required bool imagesChanged,
  }) =>
      imagesChanged ||
      changed.keys.any(
        (key) =>
            reviewTriggers.contains(key) ||
            (!fixedFields.contains(key) && key != 'insurance_expiry'),
      );

  static String formatDate(DateTime date) {
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');
    return '${date.year}-$month-$day';
  }

  static String displayDate(DateTime date) =>
      '${date.day} ${GarajiDates.monthsAr[date.month - 1]} ${date.year}';

  static DateTime? parseDate(String? raw) => DynamicFieldsPolicy.parseDate(raw);

  static String? expiryWarning(Vehicle vehicle, {required DateTime now}) {
    final registration = parseDate(vehicle.fieldValues['registration_expiry']);
    final license = registration == null ? parseDate(vehicle.fieldValues['license_expiry']) : null;
    final expiry = registration ?? license ?? parseDate(vehicle.insuranceExpiry);
    if (expiry == null) return null;

    final today = DateTime(now.year, now.month, now.day);
    final days = expiry.difference(today).inDays;
    if (registration != null) {
      if (days < 0) return 'السنوية منتهية';
      if (days == 0) return 'السنوية تنتهي اليوم';
      if (days <= insuranceWarningWindow.inDays) return 'السنوية تنتهي خلال $days يوم';
      return null;
    }
    if (license != null) {
      if (days < 0) return 'الإجازة منتهية';
      if (days == 0) return 'الإجازة تنتهي اليوم';
      if (days <= insuranceWarningWindow.inDays) return 'الإجازة تنتهي خلال $days يوم';
      return null;
    }
    if (days < 0) return 'التأمين منتهٍ';
    if (days == 0) return 'التأمين ينتهي اليوم';
    if (days <= insuranceWarningWindow.inDays) return 'التأمين ينتهي خلال $days يوم';
    return null;
  }

  static bool canSetDefault(Vehicle vehicle) =>
      vehicle.isApproved && vehicle.isActive && !vehicle.isDefault;

  static String? setDefaultBlockedReason(Vehicle vehicle) {
    if (vehicle.isDefault) return 'هذه مركبتك الافتراضية';
    if (!vehicle.isApproved) return 'تُعتمد المركبة أولاً ثمّ تصير افتراضية';
    if (!vehicle.isActive) return 'هذه المركبة محذوفة';
    return null;
  }

  static String? adminNotesToShow(Vehicle vehicle) {
    if (vehicle.status != ApprovalStatus.rejected) return null;
    final notes = vehicle.adminNotes?.trim();
    return (notes == null || notes.isEmpty) ? null : notes;
  }

  static String? servicesLine(Vehicle vehicle) {
    if (!vehicle.isApproved) return null;
    final labels = [
      if (vehicle.serves(CaptainMode.fullCar)) 'سيارة كاملة',
      if (vehicle.serves(CaptainMode.seats)) 'مقاعد',
      if (vehicle.servesMail) 'بريد',
    ];
    return labels.isEmpty ? null : 'تعمل بـ: ${labels.join(' · ')}';
  }

  static String? replaceNotice(List<Vehicle> vehicles) {
    final active = vehicles.where((vehicle) => vehicle.isActive).toList();
    if (active.isEmpty) return null;

    final approved = active.where((vehicle) => vehicle.isApproved).toList();
    final waiting = active.where((vehicle) => !vehicle.isApproved).toList();
    return [
      'لكلّ كابتن مركبةٌ واحدة.',
      if (approved.isNotEmpty)
        'تبقى تعمل بـ${approved.first.displayName} حتى توافق الإدارة على الجديدة، وعندها تُحذف تلقائياً.',
      if (waiting.isNotEmpty) 'وطلبُ المركبة الذي لم يُعتمد بعد يُلغى.',
    ].join(' ');
  }

  static String? replacementBanner(List<Vehicle> vehicles) {
    final active = vehicles.where((vehicle) => vehicle.isActive);
    final hasApproved = active.any((vehicle) => vehicle.isApproved);
    final pending = active.where((vehicle) => vehicle.status == ApprovalStatus.pending);
    if (!hasApproved || pending.isEmpty) return null;
    return 'مركبتك الجديدة (${pending.first.displayName}) بانتظار موافقة الإدارة — '
        'عند اعتمادها تحلّ محلّ الحالية تلقائياً.';
  }

  static String? typeName(Vehicle vehicle, AppConfig config) {
    final embedded = vehicle.vehicleType?.nameAr;
    if (embedded != null && embedded.isNotEmpty) return embedded;
    return config.vehicleTypeById(vehicle.vehicleTypeId)?.nameAr;
  }

  static int? seats(Vehicle vehicle, AppConfig config) =>
      vehicle.effectiveSeats ??
      config.vehicleTypeById(vehicle.vehicleTypeId)?.seatsCount;

  static VehicleRejection classify(Object error) {
    if (error is! ApiException) return VehicleRejection.other;
    if (error.isNetwork) return VehicleRejection.network;

    return switch (error.errorCode) {
      ErrorCodes.validation => VehicleRejection.validation,
      ErrorCodes.vehicleNotApproved => VehicleRejection.notApproved,
      ErrorCodes.modeLocked => VehicleRejection.locked,
      ErrorCodes.notFound => VehicleRejection.notFound,
      _ => VehicleRejection.other,
    };
  }
}
