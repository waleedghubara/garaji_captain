import 'package:garaji_core/garaji_core.dart';

enum StatsPeriod {
  day('day', 'اليوم', 1),
  week('week', 'الأسبوع', 7),
  month('month', 'الشهر', 31);

  const StatsPeriod(this.value, this.labelAr, this.windowDays);

  final String value;
  final String labelAr;

  final int windowDays;

  static StatsPeriod parse(String? raw) => values.firstWhere(
        (period) => period.value == raw,
        orElse: () => StatsPeriod.week,
      );
}

class StatsPolicy {
  const StatsPolicy._();

  static const int maxBars = 62;

  static List<StatsPoint> denseSeries(
    CaptainStats stats,
    StatsPeriod period, {
    DateTime? today,
  }) {
    final byDate = {for (final point in stats.series) point.date: point};
    final end = _parseDate(stats.to) ??
        _edge(stats.series, last: true) ??
        _dateOnly(today ?? DateTime.now());
    var start = _parseDate(stats.from) ??
        _edge(stats.series, last: false) ??
        end.subtract(Duration(days: period.windowDays - 1));
    if (start.isAfter(end)) start = end;

    var days = end.difference(start).inDays + 1;
    if (days > maxBars) {
      start = end.subtract(const Duration(days: maxBars - 1));
      days = maxBars;
    }
    return List.generate(days, (index) {
      final key = formatDate(start.add(Duration(days: index)));
      return byDate[key] ?? StatsPoint(date: key);
    });
  }

  static int completionPercent(CaptainStats stats) {
    if (stats.tripsTotal <= 0) return 0;
    return (stats.tripsCompleted * 100 / stats.tripsTotal).round().clamp(0, 100);
  }

  static int totalIncome(CaptainStats stats) => stats.earningsNet + stats.mailEarnings;

  static bool showMail(CaptainStats stats, {required bool featureOn}) =>
      featureOn || stats.mailTotal > 0 || stats.mailEarnings != 0;

  static int maxEarnings(Iterable<StatsPoint> points) =>
      points.fold(0, (max, point) => point.earnings > max ? point.earnings : max);

  static String barLabel(
    StatsPoint point,
    StatsPeriod period, {
    required int index,
    required int count,
  }) {
    final date = _parseDate(point.date);
    if (date == null) return '';
    return switch (period) {
      StatsPeriod.day => 'اليوم',
      StatsPeriod.week => weekdayShort(date),
      StatsPeriod.month =>
        (index % 5 == 0 || index == count - 1) ? '${date.day}' : '',
    };
  }

  static String weekdayShort(DateTime date) => const {
        DateTime.monday: 'ن',
        DateTime.tuesday: 'ث',
        DateTime.wednesday: 'ر',
        DateTime.thursday: 'خ',
        DateTime.friday: 'ج',
        DateTime.saturday: 'س',
        DateTime.sunday: 'ح',
      }[date.weekday]!;

  static String staleLabel(DateTime fetchedAt, DateTime now) {
    final diff = now.difference(fetchedAt);
    if (diff.inMinutes < 1) return 'آخر تحديث قبل لحظات';
    if (diff.inHours < 1) return 'آخر تحديث قبل ${_countAr(diff.inMinutes, 'دقيقة', 'دقيقتين', 'دقائق')}';
    if (diff.inDays < 1) return 'آخر تحديث قبل ${_countAr(diff.inHours, 'ساعة', 'ساعتين', 'ساعات')}';
    return 'آخر تحديث قبل ${_countAr(diff.inDays, 'يوم', 'يومين', 'أيام')}';
  }

  static String _countAr(int n, String one, String two, String few) {
    if (n == 1) return one;
    if (n == 2) return two;
    if (n >= 3 && n <= 10) return '$n $few';
    return '$n $one';
  }

  static String formatDate(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-'
      '${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';

  static DateTime? _parseDate(String? raw) {
    if (raw == null || raw.length < 10) return null;
    final parsed = DateTime.tryParse(raw.substring(0, 10));
    return parsed == null ? null : _dateOnly(parsed);
  }

  static DateTime _dateOnly(DateTime date) =>
      DateTime.utc(date.year, date.month, date.day);

  static DateTime? _edge(List<StatsPoint> series, {required bool last}) {
    final dates = series.map((p) => _parseDate(p.date)).whereType<DateTime>().toList()
      ..sort();
    if (dates.isEmpty) return null;
    return last ? dates.last : dates.first;
  }
}
