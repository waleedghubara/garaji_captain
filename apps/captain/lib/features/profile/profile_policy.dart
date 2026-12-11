import 'package:garaji_core/garaji_core.dart';

import '../../shared/picked_image.dart';

class ProfileChanges {
  const ProfileChanges({this.name, this.email, this.imagePath});

  final String? name;
  final String? email;
  final String? imagePath;

  bool get isEmpty => name == null && email == null && imagePath == null;
}

class ProfilePolicy {
  const ProfilePolicy._();

  static const int minName = 2;
  static const int maxName = 100;

  static const int maxEmail = 100;

  static const int maxImageBytes = 5 * 1024 * 1024;

  static Map<String, String> validate({
    required String name,
    required String email,
    PickedImage? image,
  }) {
    final errors = <String, String>{};
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) {
      errors['name'] = 'أدخل اسمك';
    } else if (trimmedName.length < minName) {
      errors['name'] = 'الاسم حرفان على الأقلّ';
    } else if (trimmedName.length > maxName) {
      errors['name'] = 'الطول الأقصى $maxName حرفاً';
    }

    final emailError = Validators.emailOptional(email);
    if (emailError != null) errors['email'] = emailError;

    if (image != null && image.sizeBytes > maxImageBytes) {
      errors['profile_image'] = 'حجم الصورة أكبر من 5 م.ب — اختر صورة أصغر';
    }
    return errors;
  }

  static ProfileChanges changes({
    required Captain original,
    required String name,
    required String email,
    PickedImage? image,
  }) {
    final trimmedName = name.trim();
    final trimmedEmail = email.trim();
    return ProfileChanges(
      name: trimmedName.isNotEmpty && trimmedName != original.name.trim()
          ? trimmedName
          : null,
      email: trimmedEmail.isNotEmpty && trimmedEmail != (original.email ?? '').trim()
          ? trimmedEmail
          : null,
      imagePath: image?.path,
    );
  }

  static String tripsLabel(int total) =>
      total == 0 ? 'لا رحلات بعد' : '$total رحلة';

  static String? fieldOf(ApiException error) {
    final keys = error.errors?.keys;
    if (keys == null || keys.isEmpty) return null;
    final field = keys.first;
    return field == 'file' ? 'profile_image' : field;
  }
}
