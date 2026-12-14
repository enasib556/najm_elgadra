import 'package:hr/core/networking/api_guard.dart';

enum RequestStatus { pending, approved, rejected, cancelled }

/// One approval step (`steps[]`): approver label + its status.
class RequestStep {
  final String label;
  final String? labelEn;
  final String status;

  const RequestStep({required this.label, required this.status, this.labelEn});

  factory RequestStep.fromJson(Map<String, dynamic> j) {
    final a = obj(j['approver']);
    return RequestStep(
      label: (j['label'] ?? a['name'] ?? '').toString(),
      labelEn: a['nameEn'] as String?,
      status: (j['status'] ?? '').toString(),
    );
  }

  bool get done => status == 'approved';
}

/// A request from `GET me/requests` (leave, correction, device, other, manual).
class RequestItem {
  final String id;
  final String code;
  final String type;
  final String title;
  final String summary;
  final RequestStatus status;
  final List<RequestStep> steps;
  final String? project;
  final String? note;
  final DateTime? createdAt;
  final String requesterId;
  final String? requester;

  /// File urls (`attachments[].url`).
  final List<String> attachments;

  /// Who closed it and at which step (`decision.by` · `decision.step`).
  final String? decidedBy;

  const RequestItem({
    required this.id,
    required this.code,
    required this.type,
    required this.title,
    required this.summary,
    required this.status,
    this.steps = const [],
    this.project,
    this.note,
    this.createdAt,
    this.requesterId = '',
    this.requester,
    this.attachments = const [],
    this.decidedBy,
  });

  factory RequestItem.fromJson(Map<String, dynamic> j) {
    final requester = j['requester'];
    final d = obj(j['decision']);
    final by = [d['by'], d['step']].whereType<String>().where((x) => x.isNotEmpty).join(' — ');
    return RequestItem(
      id: (j['_id'] ?? j['id'] ?? '').toString(),
      code: (j['code'] ?? '').toString(),
      type: (j['type'] ?? '').toString(),
      title: (j['title'] ?? '').toString(),
      summary: (j['summary'] ?? '').toString(),
      status: statusOf(j['status']),
      steps: objs(j['steps']).map(RequestStep.fromJson).toList(),
      project: obj(j['project'])['name'] as String?,
      note: (d['note'] ?? j['decisionNote'] ?? j['rejectionReason']) as String?,
      createdAt: DateTime.tryParse((j['createdAt'] ?? '').toString())?.toLocal(),
      requesterId: (requester is Map ? requester['_id'] : requester ?? '').toString(),
      requester: requester is Map ? requester['name'] as String? : null,
      // Set: the same file listed twice is shown once.
      attachments: {
        for (final a in (j['attachments'] as List? ?? const []))
          if ((a is Map ? a['url'] : a) case final String u when u.isNotEmpty) u,
      }.toList(),
      decidedBy: by.isEmpty ? null : by,
    );
  }

  static RequestStatus statusOf(Object? s) => switch (s) {
    'approved' => RequestStatus.approved,
    'rejected' => RequestStatus.rejected,
    'cancelled' || 'canceled' => RequestStatus.cancelled,
    _ => RequestStatus.pending,
  };

  /// Approved steps (drawn green on the approval path).
  int get done => steps.where((s) => s.done).length;
}
