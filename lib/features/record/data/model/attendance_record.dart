import 'package:hr/core/helpers/formatters.dart';
import 'package:hr/core/networking/api_guard.dart';

enum RecordKind { app, manual, correction, absent }

/// One attendance day from `GET me/attendance`.
class AttendanceRecord {
  final DateTime day;
  final String dayKey;
  final DateTime? checkIn;
  final DateTime? checkOut;
  final RecordKind kind;
  final String status;
  final int lateMinutes;
  final String? project;

  const AttendanceRecord({
    required this.day,
    required this.dayKey,
    required this.kind,
    required this.status,
    this.checkIn,
    this.checkOut,
    this.lateMinutes = 0,
    this.project,
  });

  factory AttendanceRecord.fromJson(Map<String, dynamic> j) {
    final key = (j['dayKey'] ?? '').toString();
    final status = (j['status'] ?? '').toString();
    final source = (j['source'] ?? obj(j['checkIn'])['source'] ?? 'app').toString();
    return AttendanceRecord(
      day: DateTime.tryParse(key) ?? DateTime.now(),
      dayKey: key,
      checkIn: Fmt.parse(obj(j['checkIn'])['at']),
      checkOut: Fmt.parse(obj(j['checkOut'])['at']),
      status: status,
      lateMinutes: (j['lateMinutes'] as num?)?.toInt() ?? 0,
      project: obj(j['project'])['name'] as String?,
      kind: status == 'absent'
          ? RecordKind.absent
          : switch (source) {
              'manual' => RecordKind.manual,
              'correction' => RecordKind.correction,
              _ => RecordKind.app,
            },
    );
  }

  bool get late => status == 'late' || lateMinutes > 0;
}

/// A month of records plus the server counters.
class RecordMonth {
  final List<AttendanceRecord> items;
  final int present;
  final int late;
  final int absent;
  final int leave;

  const RecordMonth(this.items, {this.present = 0, this.late = 0, this.absent = 0, this.leave = 0});

  int get manual => items.where((r) => r.kind == RecordKind.manual).length;
}
