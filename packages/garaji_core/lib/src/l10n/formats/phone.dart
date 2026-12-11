import 'digits.dart';

class PhoneFormat {
  const PhoneFormat._();

  static final RegExp _iraqi = RegExp(r'^07[3-9][0-9]{8}$');

  static String normalizeIraq(String input) {
    var value = ArabicDigits.toWestern(input);
    value = value.replaceAll(RegExp(r'[\s\-()]'), '');
    if (value.startsWith('+964')) {
      value = value.substring(4);
    } else if (value.startsWith('00964')) {
      value = value.substring(5);
    } else if (value.startsWith('964') && value.length >= 12) {
      value = value.substring(3);
    }
    if (value.length == 10 && !value.startsWith('0')) {
      value = '0$value';
    }
    return value;
  }

  static bool isValidIraq(String input) =>
      _iraqi.hasMatch(normalizeIraq(input));

  static String pretty(String input) {
    final value = normalizeIraq(input);
    if (!_iraqi.hasMatch(value)) return value;
    return '${value.substring(0, 4)} ${value.substring(4, 7)} '
        '${value.substring(7)}';
  }

  static String toInternational(String input) {
    final value = normalizeIraq(input);
    return value.startsWith('0') ? '964${value.substring(1)}' : value;
  }
}
