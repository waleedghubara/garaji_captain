import 'arabic_count.dart';

class GarajiDates {
  const GarajiDates._();

  static const Duration baghdadOffset = Duration(hours: 3);

  static const List<String> monthsAr = [
    'كانون الثاني', 'شباط', 'آذار', 'نيسان', 'أيار', 'حزيران',
    'تموز', 'آب', 'أيلول', 'تشرين الأول', 'تشرين الثاني', 'كانون الأول',
  ];

  static const List<String> weekdaysAr = [
    'الاثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة', 'السبت', 'الأحد',
  ];

  static DateTime toBaghdad(DateTime instant) =>
      instant.toUtc().add(baghdadOffset);

  static String time(DateTime instant) {
    final local = toBaghdad(instant);
    final hour12 = local.hour % 12 == 0 ? 12 : local.hour % 12;
    final minute = local.minute.toString().padLeft(2, '0');
    return '$hour12:$minute ${local.hour < 12 ? 'ص' : 'م'}';
  }

  static String dayMonth(DateTime instant) {
    final local = toBaghdad(instant);
    return '${local.day} ${monthsAr[local.month - 1]}';
  }

  static String full(DateTime instant) {
    final local = toBaghdad(instant);
    return '${weekdaysAr[local.weekday - 1]} ${dayMonth(instant)} '
        '${time(instant)}';
  }

  static String relativeDay(DateTime instant, {required DateTime now}) {
    final a = toBaghdad(instant);
    final b = toBaghdad(now);
    final days = DateTime(a.year, a.month, a.day)
        .difference(DateTime(b.year, b.month, b.day))
        .inDays;
    return switch (days) {
      0 => 'اليوم',
      1 => 'غداً',
      -1 => 'أمس',
      _ => dayMonth(instant),
    };
  }

  static String countdown(Duration duration) {
    final total = duration.isNegative ? Duration.zero : duration;
    final minutes = total.inMinutes;
    final seconds = total.inSeconds % 60;
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  static String ago(Duration elapsed) {
    final seconds = elapsed.inSeconds;
    if (seconds < 60) return 'قبل ${ArabicCount.of(seconds, 'ثانية', 'ثانيتين', 'ثوانٍ')}';
    final minutes = elapsed.inMinutes;
    if (minutes < 60) return 'قبل ${ArabicCount.of(minutes, 'دقيقة', 'دقيقتين', 'دقائق')}';
    final hours = elapsed.inHours;
    if (hours < 24) return 'قبل ${ArabicCount.of(hours, 'ساعة', 'ساعتين', 'ساعات')}';
    return 'قبل ${ArabicCount.of(elapsed.inDays, 'يوم', 'يومين', 'أيام')}';
  }

  static String toIsoBaghdad(DateTime instant) {
    final local = toBaghdad(instant);
    String two(int v) => v.toString().padLeft(2, '0');
    return '${local.year.toString().padLeft(4, '0')}-${two(local.month)}-'
        '${two(local.day)}T${two(local.hour)}:${two(local.minute)}:'
        '${two(local.second)}+03:00';
  }
}
