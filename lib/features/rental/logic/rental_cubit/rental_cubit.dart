import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import 'package:hr/core/app_features/session_cubit/session_cubit.dart';
import 'package:hr/core/networking/api_result.dart';
import 'package:hr/features/rental/data/rental_repo.dart';
import 'package:hr/features/rental/logic/rental_cubit/rental_state.dart';

export 'package:hr/features/rental/logic/rental_cubit/rental_state.dart';

/// Rental attendance: site, worker toggles and a two-tap date range.
class RentalCubit extends Cubit<RentalState> {
  final RentalRepo _repo;

  final SessionCubit _session;

  RentalCubit(this._repo, this._session) : super(_initial(_session));

  static RentalState _initial(SessionCubit session) {
    final now = DateTime.now();
    final sites = session.state.user?.projects ?? const [];
    return RentalState(
      month: DateTime(now.year, now.month),
      start: now.day,
      end: now.day,
      projectId: sites.length == 1 ? sites.first.id : null,
      siteName: sites.length == 1 ? sites.first.name : null,
    );
  }

  Future<void> load() async {
    emit(state.copyWith(loading: true, error: () => null));
    final r = await _repo.workers(state.projectId);
    if (isClosed) return;
    r.when(
      success: (w) => emit(state.copyWith(workers: w, loading: false)),
      failure: (f) => emit(state.copyWith(workers: const [], loading: false, error: f.getAllError)),
    );
  }

  void setSite(String id) {
    final site = (_session.state.user?.projects ?? const []).where((p) => p.id == id).firstOrNull;
    emit(state.copyWith(projectId: id, siteName: site?.name));
    load();
  }

  /// Returns false when the worker is locked (UI shows why).
  bool toggle(int i) {
    final w = state.workers[i];
    if (state.locked(w)) return false;
    emit(state.copyWith(workers: [...state.workers]..[i] = w.withPresent(!w.present)));
    return true;
  }

  void selectAll() =>
      emit(state.copyWith(workers: [for (final w in state.workers) state.locked(w) ? w : w.withPresent(true)]));

  void openCalendar() => emit(state.copyWith(picking: false, touched: false));

  void tapDay(int d) {
    if (!state.picking) return emit(state.copyWith(start: d, end: d, picking: true, touched: true));
    d < state.start
        ? emit(state.copyWith(start: d, end: state.start, picking: false))
        : emit(state.copyWith(end: d, picking: false));
  }

  void confirm() => emit(state.copyWith(end: state.picking ? state.start : state.end, picking: false));

  Future<ApiResult<String>> submit() async {
    emit(state.copyWith(sending: true));
    final f = DateFormat('yyyy-MM-dd');
    final ids = [
      for (final w in state.workers)
        if (w.present && !state.locked(w)) w.id,
    ];
    final r = await _repo.attendance(
      state.projectId!,
      f.format(state.day(state.start)),
      f.format(state.day(state.end)),
      ids,
    );
    if (!isClosed) emit(state.copyWith(sending: false));
    return r;
  }
}
