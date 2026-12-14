import 'package:hr/core/networking/api_guard.dart';
import 'package:hr/core/networking/api_result.dart';
import 'package:hr/core/networking/api_service.dart';
import 'package:hr/core/networking/end_points.dart';
import 'package:hr/features/requests/data/model/request_item.dart';

/// `me/requests*`: list, details, cancel and the five request forms.
class RequestsRepo {
  final ApiService _api;

  RequestsRepo(this._api);

  /// All pages of my requests; [status] = `pending` · `approved` · `rejected`.
  Future<ApiResult<List<RequestItem>>> list({String? status}) => guard(() async {
    final out = <RequestItem>[];
    for (var page = 1; page < 20; page++) {
      final q = {'page': page, 'status': ?status};
      final d = obj(await _api.getData(endPoint: EndPoints.requests, query: q));
      out.addAll(objs(d['items']).map(RequestItem.fromJson));
      if (obj(d['pagination'])['hasNext'] != true) break;
    }
    return out;
  });

  Future<ApiResult<RequestItem>> get(String id) =>
      guard(() async => RequestItem.fromJson(unwrap(await _api.getData(endPoint: EndPoints.request(id)))));

  /// A detail answers either the request itself or `{request, …extras}`.
  static Map<String, dynamic> unwrap(Object? data) {
    final d = obj(data);
    return d['request'] is Map ? {...d, ...obj(d['request'])} : d;
  }

  Future<ApiResult<String>> cancel(String id) => _send(EndPoints.cancelRequest(id), null);

  /// [attachments] = `data:image/jpeg;base64,…` strings.
  Future<ApiResult<String>> leave({
    required String type,
    required String from,
    required String to,
    String? reason,
    String? substituteId,
    List<String> attachments = const [],
  }) => _send(EndPoints.leave, {
    'type': type,
    'fromKey': from,
    'toKey': to,
    if ((reason ?? '').isNotEmpty) 'reason': reason,
    'substituteId': ?substituteId,
    if (attachments.isNotEmpty) 'attachments': attachments,
  });

  /// [checkInAt] / [checkOutAt] = the corrected times (ISO 8601).
  Future<ApiResult<String>> correction({
    required String dayKey,
    required String type,
    required String reason,
    DateTime? checkInAt,
    DateTime? checkOutAt,
    String? projectId,
    List<String> attachments = const [],
  }) => _send(EndPoints.correction, {
    'dayKey': dayKey,
    'correctionType': type,
    'reason': reason,
    'checkInAt': ?checkInAt?.toUtc().toIso8601String(),
    'checkOutAt': ?checkOutAt?.toUtc().toIso8601String(),
    'projectId': ?projectId,
    if (attachments.isNotEmpty) 'attachments': attachments,
  });

  Future<ApiResult<String>> other({
    required String category,
    required String title,
    required String details,
    List<String> attachments = const [],
  }) => _send(EndPoints.other, {
    'category': category,
    'title': title,
    'details': details,
    if (attachments.isNotEmpty) 'attachments': attachments,
  });

  Future<ApiResult<String>> manual({
    required List<String> users,
    required String dayKey,
    required String projectId,
    required String movement,
    required String reason,
    DateTime? checkInAt,
    DateTime? checkOutAt,
    String? notes,
    List<String> attachments = const [],
  }) => _send(EndPoints.manual, {
    'users': users,
    'dayKey': dayKey,
    'projectId': projectId,
    'movement': movement,
    'reason': reason,
    'checkInAt': ?checkInAt?.toUtc().toIso8601String(),
    'checkOutAt': ?checkOutAt?.toUtc().toIso8601String(),
    if ((notes ?? '').isNotEmpty) 'notes': notes,
    if (attachments.isNotEmpty) 'attachments': attachments,
  });

  /// Extras / safety sheets (`EndPoints.extras`, `EndPoints.safety`).
  Future<ApiResult<String>> sheet(String endPoint, Map<String, dynamic> body) => _send(endPoint, body);

  /// Posts a form; returns the request code (or the server message).
  Future<ApiResult<String>> _send(String endPoint, Map<String, dynamic>? body) => guard(() async {
    final r = await _api.postRaw(endPoint: endPoint, data: body);
    final d = obj(r['data']);
    return (d['code'] ?? obj(d['request'])['code'] ?? r['message'] ?? '').toString();
  });
}
