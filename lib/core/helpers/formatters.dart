import 'package:intl/intl.dart';

import 'package:hr/core/constance/cache_variables.dart';

/// Date / time formatting for API values in the current app language.
abstract final class Fmt {
  static String get _lang => VariablesCache.languageCode ?? 'ar';

  /// ISO string → local time (null-safe).
  static DateTime? parse(Object? iso) => iso is String ? DateTime.tryParse(iso)?.toLocal() : null;

  /// `2026-12-03` → DateTime (local midnight).
  static DateTime? day(Object? key) => key is String ? DateTime.tryParse(key) : null;

  /// `20:00` → `8:00 م` / `8:00 PM`.
  static String hhmm(String? v) {
    if (v == null || !v.contains(':')) return '—';
    final p = v.split(':');
    return time(DateTime(2000, 1, 1, int.tryParse(p[0]) ?? 0, int.tryParse(p[1]) ?? 0));
  }

  static String time(DateTime? t) => t == null ? '—' : DateFormat.jm(_lang).format(t);

  /// `3/12/2026`.
  static String date(DateTime? t) => t == null ? '—' : DateFormat('d/M/yyyy', _lang).format(t);

  /// `الخميس 3/12`.
  static String dayDate(DateTime? t) => t == null ? '—' : DateFormat('EEEE d/M', _lang).format(t);

  /// `3 ديسمبر`.
  static String dayMonth(DateTime? t) => t == null ? '—' : DateFormat('d MMMM', _lang).format(t);

  /// `سبت` / `Sat`.
  static String shortDay(DateTime? t) => t == null
      ? ''
      : (_lang == 'ar' ? DateFormat.EEEE('ar').format(t).replaceFirst('ال', '') : DateFormat.E('en').format(t));

  static String weekday(DateTime? t) => t == null ? '—' : DateFormat.EEEE(_lang).format(t);

  static String monthYear(DateTime t) => DateFormat.yMMMM(_lang).format(t);

  /// Minutes → `2 س 15 د` / `2h 15m`.
  static String minutes(int m) {
    final ar = _lang == 'ar';
    final h = m ~/ 60, r = m % 60;
    if (h == 0) return ar ? '$r د' : '${r}m';
    if (r == 0) return ar ? '$h س' : '${h}h';
    return ar ? '$h س $r د' : '${h}h ${r}m';
  }

  /// Elapsed `hh:mm` since [from].
  static String clock(DateTime from, [DateTime? now]) {
    final d = (now ?? DateTime.now()).difference(from);
    final m = d.inMinutes < 0 ? 0 : d.inMinutes;
    return '${(m ~/ 60).toString().padLeft(2, '0')}:${(m % 60).toString().padLeft(2, '0')}';
  }

  /// `yyyy-MM-dd`.
  /// Hour on a 0–48 axis as a short clock label (`6:30 PM`).
  static String hour(double h) {
    final m = (h * 60).round() % (24 * 60);
    return DateFormat.jm(_lang).format(DateTime(2000, 1, 1, m ~/ 60, m % 60));
  }

  static String key(DateTime t) => DateFormat('yyyy-MM-dd', 'en').format(t);

  /// `yyyy-MM`.
  static String month(DateTime t) => DateFormat('yyyy-MM', 'en').format(t);
}
