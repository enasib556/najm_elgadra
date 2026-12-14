import 'package:hr/core/helpers/formatters.dart';
import 'package:hr/core/networking/api_guard.dart';

enum MessageType { mine, circular, warning, task, letter }

/// One line of a conversation after the first message.
class ChatLine {
  final String text;
  final bool mine;
  final String? who;

  const ChatLine(this.text, {this.mine = false, this.who});

  /// `{reply|body|text, mine|fromMe, name|by.name}`.
  factory ChatLine.fromJson(Map<String, dynamic> r) => ChatLine(
    (r['reply'] ?? r['body'] ?? r['text'] ?? '').toString(),
    mine: r['mine'] == true || r['fromMe'] == true,
    who: (r['name'] ?? obj(r['by'])['name'] ?? obj(r['user'])['name']) as String?,
  );
}

class InboxMessage {
  final String id;
  final MessageType type;
  final String subject;
  final String body;
  final String date;
  final bool read;
  final bool canReply;
  final String? due;
  final String? sender;

  /// Replies after [body], oldest first (his and the other side's).
  final List<ChatLine> thread;

  const InboxMessage({
    required this.id,
    required this.type,
    required this.subject,
    required this.date,
    this.body = '',
    this.read = false,
    this.canReply = false,
    this.due,
    this.sender,
    this.thread = const [],
  });

  bool get sent => type == MessageType.mine;

  /// One receipt of `GET me/inbox` (or the message from `GET me/inbox/:id`).
  /// The list sends `thread` as a preview object; only the detail has lines.
  factory InboxMessage.fromJson(Map<String, dynamic> j) {
    final from = obj(j['from']);
    final lines = linesOf(j['thread'] is List ? j['thread'] : j['replies']);
    final my = j['myReply'] as String?;
    return InboxMessage(
      id: (j['_id'] ?? j['id'] ?? '').toString(),
      type: switch (j['type']) {
        'warning' => MessageType.warning,
        'task' => MessageType.task,
        'letter' => MessageType.letter,
        'mine' || 'sent' => MessageType.mine,
        _ => MessageType.circular,
      },
      subject: (j['subject'] ?? '').toString(),
      body: (j['body'] ?? '').toString(),
      date: Fmt.date(Fmt.parse(j['createdAt'])),
      read: j['read'] == true,
      canReply: j['needReply'] == true,
      due: j['dueKey'] as String?,
      sender: (j['fromName'] ?? from['name']) as String?,
      thread: lines.isEmpty && (my ?? '').isNotEmpty ? [ChatLine(my!, mine: true)] : lines,
    );
  }

  /// One row of `GET me/messages`: what he sent, with the answers.
  factory InboxMessage.sent(Map<String, dynamic> j) => InboxMessage(
    id: (j['_id'] ?? j['id'] ?? '').toString(),
    type: MessageType.mine,
    subject: (j['subject'] ?? '').toString(),
    body: (j['body'] ?? '').toString(),
    date: Fmt.date(Fmt.parse(j['createdAt'])),
    read: true,
    thread: linesOf(j['thread'] is List ? j['thread'] : j['replies']),
  );

  /// `[{reply, mine, name, at}]` → lines, empty ones dropped.
  static List<ChatLine> linesOf(Object? raw) =>
      [for (final r in objs(raw)) ChatLine.fromJson(r)].where((x) => x.text.isNotEmpty).toList();

  InboxMessage copyWith({bool? read, ChatLine? add, List<ChatLine>? thread}) => InboxMessage(
    id: id,
    type: type,
    subject: subject,
    body: body,
    date: date,
    canReply: canReply,
    due: due,
    read: read ?? this.read,
    sender: sender,
    thread: [...(thread ?? this.thread), ?add],
  );
}
