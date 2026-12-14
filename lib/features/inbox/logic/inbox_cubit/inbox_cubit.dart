import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hr/core/networking/api_result.dart';
import 'package:hr/features/inbox/data/model/inbox_message.dart';
import 'package:hr/features/inbox/data/repo/inbox_repo.dart';
import 'package:hr/features/inbox/logic/inbox_cubit/inbox_state.dart';

/// Messages & circulars (`me/inbox`): tabs, expand (marks read) and replies.
class InboxCubit extends Cubit<InboxState> {
  final InboxRepo _repo;

  InboxCubit(this._repo) : super(const InboxState());

  /// Inbox + what he sent (`me/messages`, the «رسائلي» tab).
  Future<void> load() async {
    emit(state.copyWith(loading: true, error: () => null));
    final sentF = _pages(_repo.getSent);
    final (inbox, err) = await _pages(_repo.getInbox);
    final (sent, _) = await sentF;
    if (isClosed) return;
    if (err != null) return emit(state.copyWith(loading: false, error: () => err));
    emit(state.copyWith(loading: false, messages: [...sent, ...inbox]));
  }

  Future<(List<InboxMessage>, String?)> _pages(Future<ApiResult<InboxPage>> Function({int page}) get) async {
    final all = <InboxMessage>[];
    for (var page = 1; page < 20; page++) {
      final r = await get(page: page);
      final p = r.when(success: (p) => p, failure: (_) => null);
      if (p == null) return (all, r.when(success: (_) => null, failure: (f) => f.getAllError()));
      all.addAll(p.items);
      if (!p.hasNext) break;
    }
    return (all, null);
  }

  void setTab(InboxTab tab) => emit(state.copyWith(tab: tab));

  /// Expands / collapses; opening an unread message stamps it read.
  Future<void> toggle(String id) async {
    final open = state.openId == id ? null : id;
    final m = state.messages.where((x) => x.id == id).firstOrNull;
    emit(state.copyWith(openId: () => open, messages: _update(id, (m) => m.copyWith(read: true))));
    if (open == null || m == null || m.sent) return;
    // Opening marks it read and brings the whole conversation (the list only
    // carries a preview).
    final r = await _repo.open(id);
    final full = r.when(success: (d) => d, failure: (_) => null);
    if (full != null && !isClosed) emit(state.copyWith(messages: _update(id, (x) => x.copyWith(thread: full.thread))));
  }

  void toggleCompose() => emit(state.copyWith(composing: !state.composing));

  /// Sends a message to management; returns the error message or null.
  Future<String?> compose(String subject, String body) async {
    final r = await _repo.send(subject, body);
    final err = r.when(success: (_) => null, failure: (f) => f.getAllError());
    if (err == null && !isClosed) {
      emit(state.copyWith(composing: false, tab: InboxTab.mine));
      await load();
    }
    return err;
  }

  void collapse() => emit(state.copyWith(openId: () => null));

  /// Adds a line to the conversation; returns the error message or null.
  Future<String?> reply(String id, String text) async {
    final sent = state.messages.where((m) => m.id == id).firstOrNull?.sent ?? false;
    final r = await _repo.reply(id, text, sent: sent);
    final err = r.when(success: (_) => null, failure: (f) => f.getAllError());
    final lines = r.when(success: (l) => l, failure: (_) => const <ChatLine>[]);
    if (err == null && !isClosed) {
      InboxMessage f(InboxMessage m) =>
          lines.isEmpty ? m.copyWith(add: ChatLine(text, mine: true)) : m.copyWith(thread: lines);
      emit(state.copyWith(messages: _update(id, f)));
    }
    return err;
  }

  List<InboxMessage> _update(String id, InboxMessage Function(InboxMessage) f) => [
    for (final m in state.messages) m.id == id ? f(m) : m,
  ];
}
