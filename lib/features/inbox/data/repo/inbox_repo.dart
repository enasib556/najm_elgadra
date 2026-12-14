import 'package:hr/core/networking/api_guard.dart';
import 'package:hr/core/networking/api_result.dart';
import 'package:hr/core/networking/api_service.dart';
import 'package:hr/core/networking/end_points.dart';
import 'package:hr/features/inbox/data/model/inbox_message.dart';

class InboxPage {
  final List<InboxMessage> items;
  final int unread;
  final bool hasNext;

  const InboxPage(this.items, {this.unread = 0, this.hasNext = false});
}

class InboxRepo {
  final ApiService _api;

  InboxRepo(this._api);

  Future<ApiResult<InboxPage>> getInbox({int page = 1}) => guard(() async {
    final d = obj(await _api.getData(endPoint: EndPoints.inbox, query: {'page': page}));
    return InboxPage(
      [for (final m in objs(d['items'])) InboxMessage.fromJson(m)],
      unread: (obj(d['meta'])['unread'] as num?)?.toInt() ?? 0,
      hasNext: obj(d['pagination'])['hasNext'] == true,
    );
  });

  /// Opening stamps `readAt` on the receipt.
  Future<ApiResult<InboxMessage>> open(String id) => guard(() async {
    final d = obj(await _api.getData(endPoint: EndPoints.message(id)));
    final m = d.containsKey('message') ? {...obj(d['message']), ...obj(d['receipt'])} : d;
    if (d['thread'] is List) m['thread'] = d['thread'];
    return InboxMessage.fromJson(m);
  });

  /// Another line in the conversation: on a message he received
  /// (`me/inbox/:id/reply`) or on one he sent (`me/messages/:id/reply`).
  /// Answers the whole conversation (`data.thread`), empty if not sent back.
  Future<ApiResult<List<ChatLine>>> reply(String id, String text, {bool sent = false}) => guard(() async {
    final to = sent ? EndPoints.sentReply(id) : EndPoints.reply(id);
    final r = await _api.postRaw(endPoint: to, data: {'reply': text});
    return InboxMessage.linesOf(obj(r['data'])['thread']);
  });

  /// What he sent to management and who answered (`GET me/messages`).
  Future<ApiResult<InboxPage>> getSent({int page = 1}) => guard(() async {
    final d = obj(await _api.getData(endPoint: EndPoints.sentMessages, query: {'page': page}));
    return InboxPage([
      for (final m in objs(d['items'])) InboxMessage.sent(m),
    ], hasNext: obj(d['pagination'])['hasNext'] == true);
  });

  /// New message to HR and the owner (`POST me/inbox`).
  Future<ApiResult<String?>> send(String subject, String body, {List<String> attachments = const []}) =>
      guard(() async {
        final data = {'subject': subject, 'body': body, if (attachments.isNotEmpty) 'attachments': attachments};
        final r = await _api.postRaw(endPoint: EndPoints.inbox, data: data);
        return r['message'] as String?;
      });
}
