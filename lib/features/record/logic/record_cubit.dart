import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hr/features/record/data/model/attendance_record.dart';
import 'package:hr/features/record/data/record_repo.dart';

class RecordState {
  final DateTime month;
  final bool loading;
  final String? error;
  final RecordMonth? data;

  const RecordState({required this.month, this.loading = false, this.error, this.data});
}

/// "My record": one month of attendance.
class RecordCubit extends Cubit<RecordState> {
  final RecordRepo _repo;

  RecordCubit(this._repo) : super(RecordState(month: DateTime(DateTime.now().year, DateTime.now().month)));

  Future<void> load([DateTime? month]) async {
    final m = month ?? state.month;
    final keep = m == state.month ? state.data : null;
    emit(RecordState(month: m, loading: true, data: keep));
    final r = await _repo.month(m);
    if (isClosed) return;
    r.when(
      success: (d) => emit(RecordState(month: m, data: d)),
      failure: (f) => emit(RecordState(month: m, data: keep, error: f.getAllError())),
    );
  }
}
