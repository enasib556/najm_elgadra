import 'package:hr/core/networking/api_guard.dart';

/// One gate check from `me/punch/context` (`active`, `range`, `device` …).
class PunchCheck {
  final String key;
  final bool passed;
  final String label;
  final String? code;

  const PunchCheck(this.key, this.passed, this.label, this.code);

  factory PunchCheck.fromJson(Map<String, dynamic> j) =>
      PunchCheck((j['key'] ?? '').toString(), j['passed'] == true, (j['label'] ?? '').toString(), j['code'] as String?);
}

/// `GET me/punch/context?lat&lng` — asked before showing the button.
class PunchContext {
  /// `in` or `out`.
  final String movement;
  final bool allowed;
  final String? blockedCode;
  final String? blockedMessage;
  final List<PunchCheck> checks;
  final String? projectId;
  final String? projectName;
  final double? radius;
  final double? lat;
  final double? lng;
  final double? distance;

  const PunchContext({
    required this.movement,
    required this.allowed,
    this.blockedCode,
    this.blockedMessage,
    this.checks = const [],
    this.projectId,
    this.projectName,
    this.radius,
    this.lat,
    this.lng,
    this.distance,
  });

  bool get isOut => movement == 'out';

  factory PunchContext.fromJson(Map<String, dynamic> j) {
    final b = obj(j['blockedBy']), p = obj(j['project']), loc = obj(p['location']);
    return PunchContext(
      movement: (j['movement'] ?? 'in').toString(),
      allowed: j['allowed'] == true,
      blockedCode: b['code'] as String?,
      blockedMessage: b['message'] as String?,
      checks: objs(j['checks']).map(PunchCheck.fromJson).toList(),
      projectId: (p['id'] ?? p['_id'])?.toString(),
      projectName: p['name'] as String?,
      radius: (p['radius'] as num?)?.toDouble(),
      lat: (loc['lat'] as num?)?.toDouble(),
      lng: (loc['lng'] as num?)?.toDouble(),
      distance: (j['distance'] as num?)?.toDouble(),
    );
  }
}

/// Reply of `POST me/punch/in|out`.
class PunchResult {
  final String message;
  final DateTime? at;
  final String? status;
  final int lateMinutes;
  final int workedMinutes;
  final String? project;

  const PunchResult(this.message, {this.at, this.status, this.lateMinutes = 0, this.workedMinutes = 0, this.project});
}
