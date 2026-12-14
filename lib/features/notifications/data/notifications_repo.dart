import 'package:hr/core/helpers/formatters.dart';
import 'package:hr/core/networking/api_guard.dart';
import 'package:hr/core/networking/api_result.dart';
import 'package:hr/core/networking/api_service.dart';
import 'package:hr/core/networking/end_points.dart';

/// One item of `GET me/notifications`.
class AppNotification {
  final String id;
  final String type;
  final String title;
  final String body;
  final DateTime? at;
  final bool read;

  /// The message it points to (`data.messageId` · `refId`), for the full text.
  final String? messageId;

  /// The request it is about (`data.requestId`): opens the request itself.
  final String? requestId;

  const AppNotification({
    required this.id,
    required this.type,
    required this.title,
    required this.body,
    this.at,
    this.read = false,
    this.messageId,
    this.requestId,
  });

  factory AppNotification.fromJson(Map<String, dynamic> j) => AppNotification(
    id: (j['_id'] ?? j['id'] ?? '').toString(),
    type: (j['type'] ?? '').toString(),
    title: (j['title'] ?? '').toString(),
    body: (j['body'] ?? '').toString(),
    at: Fmt.parse(j['createdAt']),
    read: j['read'] == true || j['readAt'] != null,
    requestId: obj(j['data'])['requestId']?.toString(),
    messageId: (obj(j['data'])['messageId'] ?? obj(j['data'])['receiptId'] ?? j['refId'] ?? j['messageId'])?.toString(),
  );

  AppNotification asRead() => AppNotification(
    id: id,
    type: type,
    title: title,
    body: body,
    at: at,
    read: true,
    messageId: messageId,
    requestId: requestId,
  );
}

class NotificationsRepo {
  final ApiService _api;

  NotificationsRepo(this._api);

  Future<ApiResult<List<AppNotification>>> list() => guard(() async {
    final out = <AppNotification>[];
    for (var page = 1; page < 10; page++) {
      final d = obj(await _api.getData(endPoint: EndPoints.notifications, query: {'page': page}));
      out.addAll(objs(d['items']).map(AppNotification.fromJson));
      if (obj(d['pagination'])['hasNext'] != true) break;
    }
    return out;
  });

  Future<ApiResult<void>> read(String id) => guard(() async => _api.postData(endPoint: EndPoints.readNotification(id)));

  Future<ApiResult<void>> readAll() => guard(() async => _api.postData(endPoint: EndPoints.readAllNotifications));
}
