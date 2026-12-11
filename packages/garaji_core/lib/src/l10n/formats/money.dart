import 'package:intl/intl.dart';

class Money {
  const Money._();

  static final NumberFormat _grouped = NumberFormat('#,###', 'en');

  static const String currencyAr = 'د.ع';

  static String iqd(num amount, {bool withCurrency = true}) {
    final rounded = amount.round();
    final sign = rounded < 0 ? '-' : '';
    final text = _grouped.format(rounded.abs());
    return withCurrency ? '$sign$text $currencyAr' : '$sign$text';
  }

  static String compact(num amount) {
    final value = amount.round();
    if (value.abs() < 1000) return iqd(value);
    final thousands = value / 1000;
    final text = thousands.truncateToDouble() == thousands
        ? thousands.toStringAsFixed(0)
        : thousands.toStringAsFixed(1);
    return '$text ألف $currencyAr';
  }

  static int roundTo(num value, int step) {
    if (step <= 1) return value.round();
    return ((value / step).round()) * step;
  }

  static int roundTo250(num value) => roundTo(value, 250);
}
