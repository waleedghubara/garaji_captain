import 'package:garaji_core/garaji_core.dart';

import '../../shared/dynamic_fields/dynamic_fields_policy.dart';
import '../../shared/picked_image.dart';

class RegisterDraft {
  const RegisterDraft({
    this.name = '',
    this.phone = '',
    this.password = '',
    this.confirmPassword = '',
    this.otpSent = false,
    this.otpCode = '',
    this.fields = const [],
    this.values = const {},
    this.images = const {},
    this.acceptedTerms = false,
  });

  final String name;
  final String phone;
  final String password;
  final String confirmPassword;

  final bool otpSent;
  final String otpCode;

  final List<RegistrationField> fields;

  final Map<String, String> values;

  final Map<String, PickedImage> images;
  final bool acceptedTerms;
}

class RegisterPolicy {
  const RegisterPolicy._();

  static const int minName = 3;
  static const int maxName = 100;
  static const int minPassword = 6;
  static const int maxPassword = 72;
  static const int otpLength = 6;

  static const List<String> fixedFields = [
    'name',
    'phone',
    'otp_code',
    'password',
    'password_confirm',
  ];

  static String missingField(RegistrationField field) => switch (field.key) {
        'profile_image' => 'يرجى اختيار صورة شخصية',
        'license_image' => 'يرجى اختيار صورة رخصة القيادة',
        'id_card_front' => 'يرجى اختيار صورة الهوية الأمامية',
        'id_card_back' => 'يرجى اختيار صورة الهوية الخلفية',
        _ => DynamicFieldsPolicy.missing(field),
      };

  static const String termsRequired =
      'يرجى الموافقة على الشروط والأحكام وسياسة الخصوصية';
  static const String otpNotSent = 'أرسل رمز التحقق إلى رقمك أولاً';

  static Map<String, String> validate(RegisterDraft draft) {
    final errors = <String, String>{};

    final name = draft.name.trim();
    if (name.isEmpty) {
      errors['name'] = 'يرجى إدخال الاسم الكامل';
    } else if (name.length < minName) {
      errors['name'] = 'الاسم قصير جداً';
    } else if (name.length > maxName) {
      errors['name'] = 'الاسم أطول من $maxName حرف';
    }

    final phone = draft.phone.trim();
    if (phone.isEmpty) {
      errors['phone'] = 'يرجى إدخال رقم الهاتف';
    } else if (!PhoneFormat.isValidIraq(phone)) {
      errors['phone'] = GarajiStrings.phoneInvalid;
    }

    if (draft.password.length < minPassword) {
      errors['password'] = 'كلمة المرور $minPassword أحرف على الأقل';
    } else if (draft.password.length > maxPassword) {
      errors['password'] = 'كلمة المرور أطول من $maxPassword حرفاً';
    }
    if (draft.confirmPassword != draft.password) {
      errors['password_confirm'] = 'كلمتا المرور غير متطابقتين';
    }

    if (!draft.otpSent) {
      errors['otp_code'] = otpNotSent;
    } else {
      final otpError = Validators.otp(draft.otpCode, length: otpLength);
      if (otpError != null) errors['otp_code'] = otpError;
    }

    errors.addAll(
      DynamicFieldsPolicy.validate(
        draft.fields,
        values: draft.values,
        images: draft.images,
        creating: true,
        missingMessage: missingField,
      ),
    );

    if (!draft.acceptedTerms) errors['terms'] = termsRequired;

    return errors;
  }

  static Map<String, Object?> fields(RegisterDraft draft) => {
        'name': draft.name.trim(),
        'phone': PhoneFormat.normalizeIraq(draft.phone),
        'password': draft.password,
        'otp_code': draft.otpCode,
        ...DynamicFieldsPolicy.textValues(draft.fields, draft.values),
      };

  static Map<String, String?> documents(RegisterDraft draft) =>
      DynamicFieldsPolicy.imagePaths(draft.fields, draft.images);
}
