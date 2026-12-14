import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hr/features/notifications/data/notifications_repo.dart';

class NotificationsState {
  final bool loading;
  final String? error;
  final List<AppNotification> items;

  const NotificationsState({this.loading = false, this.error, this.items = const []});

  int get unread => items.where((n) => !n.read).length;
}

/// Notifications list; tapping one marks it read.
class NotificationsCubit extends Cubit<NotificationsState> {
  final NotificationsRepo _repo;

  NotificationsCubit(this._repo) : super(const NotificationsState());

  Future<void> load() async {
    emit(NotificationsState(loading: true, items: state.items));
    final r = await _repo.list();
    if (isClosed) return;
    r.when(
      success: (items) => emit(NotificationsState(items: items)),
      failure: (f) => emit(NotificationsState(items: state.items, error: f.getAllError())),
    );
  }

  Future<void> read(String id) async {
    emit(NotificationsState(items: [for (final n in state.items) n.id == id ? n.asRead() : n]));
    await _repo.read(id);
  }

  Future<void> readAll() async {
    emit(NotificationsState(items: [for (final n in state.items) n.asRead()]));
    await _repo.readAll();
  }
}
