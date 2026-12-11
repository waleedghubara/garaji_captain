import '../l10n/formats/phone.dart';

class Validators {
  const Validators._();

  static String? phoneIraq(String? value) {
    if (value == null || value.trim().isEmpty) return 'أدخل رقم الهاتف';
    return PhoneFormat.isValidIraq(value) ? null : 'رقم الهاتف غير صالح';
  }

  static String? required(String? value, {String label = 'هذا الحقل'}) {
    if (value == null || value.trim().isEmpty) return '$label مطلوب';
    return null;
  }

  static String? minLength(String? value, int min, {String? label}) {
    if (value == null || value.length < min) {
      return '${label ?? 'هذا الحقل'} يجب أن يكون $min أحرف على الأقل';
    }
    return null;
  }

  static String? otp(String? value, {int length = 6}) {
    if (value == null || value.length != length) {
      return 'أدخل رمز التحقق المكوّن من $length أرقام';
    }
    return int.tryParse(value) == null ? 'الرمز أرقام فقط' : null;
  }

  static String? emailOptional(String? value) {
    final text = (value ?? '').trim();
    if (text.isEmpty) return null;
    if (text.length > 100) return 'البريد أطول من 100 حرف';
    final ok = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]{2,}$').hasMatch(text);
    return ok ? null : 'صيغة البريد الإلكتروني غير صحيحة';
  }

  static String? amount(
    num? value, {
    num? min,
    num? max,
    String label = 'المبلغ',
  }) {
    if (value == null || value <= 0) return 'أدخل $label';
    if (min != null && value < min) return 'أقل $label هو $min';
    if (max != null && value > max) return 'أكبر $label هو $max';
    return null;
  }
}
