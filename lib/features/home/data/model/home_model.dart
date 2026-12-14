import 'package:hr/core/helpers/formatters.dart';
import 'package:hr/core/networking/api_guard.dart';

/// `GET me/home` — everything the three home screens need.
class HomeModel {
  final DateTime? today;
  final HomeShift? shift;
  final HomePunch punch;
  final Map<String, int> month;
  final int pendingRequests;
  final int waitingSignature;
  final int unreadNotifications;
  final bool onLeave;

  const HomeModel({
    this.today,
    this.shift,
    required this.punch,
    this.month = const {},
    this.pendingRequests = 0,
    this.waitingSignature = 0,
    this.unreadNotifications = 0,
    this.onLeave = false,
  });

  factory HomeModel.fromJson(Map<String, dynamic> j) {
    final b = obj(j['badges']);
    final s = obj(j['shift']);
    return HomeModel(
      today: Fmt.day(j['today']),
      shift: s.isEmpty || s['start'] == null ? null : HomeShift.fromJson(s),
      punch: HomePunch.fromJson(obj(j['punch'])),
      month: {
        for (final e in obj(j['month']).entries)
          if (e.value is num) e.key: (e.value as num).toInt(),
      },
      pendingRequests: (b['myPendingRequests'] as num?)?.toInt() ?? 0,
      waitingSignature: (b['waitingMySignature'] as num?)?.toInt() ?? 0,
      unreadNotifications: (b['unreadNotifications'] as num?)?.toInt() ?? 0,
      onLeave: j['leave'] != null,
    );
  }
}

class HomeShift {
  final String name;
  final String start;
  final String end;
  final bool crossesMidnight;
  final int graceMinutes;
  final DateTime? windowOpensAt;
  final DateTime? windowClosesAt;

  const HomeShift({
    required this.name,
    required this.start,
    required this.end,
    this.crossesMidnight = false,
    this.graceMinutes = 0,
    this.windowOpensAt,
    this.windowClosesAt,
  });

  factory HomeShift.fromJson(Map<String, dynamic> j) => HomeShift(
    name: (j['name'] ?? '').toString(),
    start: (j['start'] ?? '').toString(),
    end: (j['end'] ?? '').toString(),
    crossesMidnight: j['crossesMidnight'] == true,
    graceMinutes: (j['graceMinutes'] as num?)?.toInt() ?? 0,
    windowOpensAt: Fmt.parse(j['windowOpensAt']),
    windowClosesAt: Fmt.parse(j['windowClosesAt']),
  );
}

class HomePunch {
  /// `not_yet` · `checked_in` · `checked_out`.
  final String state;
  final String? nextAction;
  final DateTime? checkInAt;
  final DateTime? checkOutAt;
  final String? status;
  final String? project;
  final int lateMinutes;
  final int workedMinutes;

  const HomePunch({
    this.state = 'not_yet',
    this.nextAction,
    this.checkInAt,
    this.checkOutAt,
    this.status,
    this.project,
    this.lateMinutes = 0,
    this.workedMinutes = 0,
  });

  bool get checkedIn => state == 'checked_in';
  bool get done => state == 'checked_out';

  factory HomePunch.fromJson(Map<String, dynamic> j) => HomePunch(
    state: (j['state'] ?? 'not_yet').toString(),
    nextAction: j['nextAction'] as String?,
    checkInAt: Fmt.parse(j['checkInAt']),
    checkOutAt: Fmt.parse(j['checkOutAt']),
    status: j['status'] as String?,
    project: j['project'] is Map ? obj(j['project'])['name'] as String? : j['project'] as String?,
    lateMinutes: (j['lateMinutes'] as num?)?.toInt() ?? 0,
    workedMinutes: (j['workedMinutes'] as num?)?.toInt() ?? 0,
  );
}
