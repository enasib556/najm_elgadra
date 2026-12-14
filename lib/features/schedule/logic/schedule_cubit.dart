import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hr/features/schedule/data/model/schedule_day.dart';
import 'package:hr/features/schedule/data/repo/schedule_repo.dart';

class ScheduleState {
  final bool loading;
  final String? error;
  final ScheduleWeek? week;

  const ScheduleState({this.loading = false, this.error, this.week});
}

/// The person's week (`me/schedule`).
class ScheduleCubit extends Cubit<ScheduleState> {
  final ScheduleRepo _repo;

  ScheduleCubit(this._repo) : super(const ScheduleState());

  Future<void> load() async {
    emit(ScheduleState(loading: true, week: state.week));
    final r = await _repo.getWeek();
    if (isClosed) return;
    r.when(
      success: (w) => emit(ScheduleState(week: w)),
      failure: (f) => emit(ScheduleState(week: state.week, error: f.getAllError())),
    );
  }
}
