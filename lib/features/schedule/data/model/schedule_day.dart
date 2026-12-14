import 'package:hr/core/helpers/formatters.dart';
import 'package:hr/core/networking/api_guard.dart';

/// One row of `GET me/schedule`. Hours sit on a 24h axis that may pass 24
/// (18 → 30 = 6 PM to 6 AM next day).
class ScheduleDay {
  final DateTime? day;
  final String name;
  final String date;
  final double? start;
  final double? end;
  final String? label;
  final bool today;
  final bool alt;

  /// `waiting` · `present` · `late` · `absent` · `leave` …
  final String? status;

  const ScheduleDay(
    this.name,
    this.date, {
    this.day,
    this.start,
    this.end,
    this.label,
    this.today = false,
    this.alt = false,
    this.status,
  });

  bool get off => start == null;

  static double? _h(Object? v) {
    if (v is! String || !v.contains(':')) return null;
    final p = v.split(':');
    return (int.tryParse(p[0]) ?? 0) + (int.tryParse(p[1]) ?? 0) / 60;
  }

  factory ScheduleDay.fromJson(Map<String, dynamic> j, {required String todayKey, String? firstStart}) {
    final d = Fmt.day(j['dayKey']);
    final sh = obj(j['shift']);
    final rest = j['isRestDay'] == true || sh['start'] == null;
    final s = rest ? null : _h(sh['start']);
    var e = rest ? null : _h(sh['end']);
    if (s != null && e != null && e <= s) e += 24;
    return ScheduleDay(
      Fmt.weekday(d),
      Fmt.dayMonth(d),
      day: d,
      start: s,
      end: e,
      label: rest ? null : '${Fmt.hhmm(sh['start'] as String?)} – ${Fmt.hhmm(sh['end'] as String?)}',
      today: j['dayKey'] == todayKey,
      alt: !rest && firstStart != null && sh['start'] != firstStart,
      status: j['status'] as String?,
    );
  }
}

/// The week from `GET me/schedule`.
class ScheduleWeek {
  final String shiftName;
  final List<ScheduleDay> days;

  const ScheduleWeek(this.shiftName, this.days);

  factory ScheduleWeek.fromJson(Map<String, dynamic> j) {
    final today = Fmt.key(DateTime.now());
    final raw = objs(j['days']);
    final first = raw.map((d) => obj(d['shift'])['start']).whereType<String>().firstOrNull;
    return ScheduleWeek((j['shiftName'] ?? '').toString(), [
      for (final d in raw) ScheduleDay.fromJson(d, todayKey: today, firstStart: first),
    ]);
  }

  /// Axis bounds rounded to whole hours.
  (double, double) get axis {
    final on = days.where((d) => !d.off);
    if (on.isEmpty) return (6, 18);
    final s = on.map((d) => d.start!).reduce((a, b) => a < b ? a : b).floorToDouble();
    final e = on.map((d) => d.end!).reduce((a, b) => a > b ? a : b).ceilToDouble();
    return (s, e);
  }

  /// Four evenly spaced hour labels for the axis (e.g. 6 PM · 12 AM · 6 AM).
  List<String> get ticks {
    final (s, e) = axis;
    return [for (var i = 0; i < 4; i++) Fmt.hour(s + (e - s) * i / 3)];
  }

  /// First working day (its start drives the punch-rule band).
  ScheduleDay? get firstShift => days.where((d) => !d.off).firstOrNull;
}
