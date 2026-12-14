import 'package:hr/features/inbox/data/model/inbox_message.dart';

enum InboxTab { all, letters, mine, circulars }

class InboxState {
  final bool loading;
  final String? error;
  final List<InboxMessage> messages;
  final InboxTab tab;
  final String? openId;
  final bool composing;

  const InboxState({
    this.loading = false,
    this.error,
    this.messages = const [],
    this.tab = InboxTab.all,
    this.openId,
    this.composing = false,
  });

  int get unread => messages.where((m) => !m.read).length;

  List<InboxMessage> get visible => messages
      .where(
        (m) => switch (tab) {
          InboxTab.all => true,
          InboxTab.circulars => m.type == MessageType.circular,
          InboxTab.mine => m.type == MessageType.mine,
          InboxTab.letters => m.type != MessageType.circular && m.type != MessageType.mine,
        },
      )
      .toList();

  InboxState copyWith({
    bool? loading,
    String? Function()? error,
    List<InboxMessage>? messages,
    InboxTab? tab,
    String? Function()? openId,
    bool? composing,
  }) => InboxState(
    loading: loading ?? this.loading,
    error: error != null ? error() : this.error,
    messages: messages ?? this.messages,
    tab: tab ?? this.tab,
    openId: openId != null ? openId() : this.openId,
    composing: composing ?? this.composing,
  );
}
