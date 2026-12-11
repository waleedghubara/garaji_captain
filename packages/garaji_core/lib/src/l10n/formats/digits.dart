class ArabicDigits {
  const ArabicDigits._();

  static const String _arabicIndic = '٠١٢٣٤٥٦٧٨٩';
  static const String _extendedArabicIndic = '۰۱۲۳۴۵۶۷۸۹';
  static const String _western = '0123456789';

  static String toWestern(String input) {
    final buffer = StringBuffer();
    for (final rune in input.runes) {
      final char = String.fromCharCode(rune);
      final arabicIndex = _arabicIndic.indexOf(char);
      if (arabicIndex >= 0) {
        buffer.write(_western[arabicIndex]);
        continue;
      }
      final extendedIndex = _extendedArabicIndic.indexOf(char);
      if (extendedIndex >= 0) {
        buffer.write(_western[extendedIndex]);
        continue;
      }
      buffer.write(char);
    }
    return buffer.toString();
  }

  static String toArabic(String input) {
    final buffer = StringBuffer();
    for (final rune in input.runes) {
      final char = String.fromCharCode(rune);
      final index = _western.indexOf(char);
      buffer.write(index >= 0 ? _arabicIndic[index] : char);
    }
    return buffer.toString();
  }
}
