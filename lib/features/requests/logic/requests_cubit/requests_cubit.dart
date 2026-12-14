import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hr/features/requests/data/model/request_item.dart';
import 'package:hr/features/requests/data/repo/requests_repo.dart';

class RequestsState {
  final bool loading;
  final String? error;
  final List<RequestItem> items;

  /// Code of the request just sent (amber ring on its card).
  final String? fresh;

  const RequestsState({this.loading = false, this.error, this.items = const [], this.fresh});
}

/// My requests (`me/requests`), shared by the tab and the request forms.
class RequestsCubit extends Cubit<RequestsState> {
  final RequestsRepo repo;

  RequestsCubit(this.repo) : super(const RequestsState());

  Future<void> load({String? fresh}) async {
    emit(RequestsState(loading: true, items: state.items, fresh: fresh ?? state.fresh));
    final r = await repo.list();
    if (isClosed) return;
    r.when(
      success: (items) => emit(RequestsState(items: items, fresh: fresh ?? state.fresh)),
      failure: (f) => emit(RequestsState(items: state.items, error: f.getAllError(), fresh: state.fresh)),
    );
  }

  /// Loads once per session; pull-to-refresh calls [load].
  void ensure() {
    if (state.items.isEmpty && !state.loading) load();
  }

  /// Cancels a pending request; returns an error message or null.
  Future<String?> cancel(String id) async {
    final r = await repo.cancel(id);
    final err = r.when(success: (_) => null, failure: (f) => f.getAllError());
    if (err == null) await load();
    return err;
  }

  void reset() => emit(const RequestsState());
}
