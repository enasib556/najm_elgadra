import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import 'package:hr/core/networking/api_result.dart';
import 'package:hr/features/rental/data/model/rental_worker.dart';
import 'package:hr/features/rental/data/rental_repo.dart';

class StopState {
  final List<RentalWorker> workers;
  final bool loading;
  final String? error;
  final int? worker;
  final DateTime date;
  final int reason;
  final String notes;
  final bool sending;

  const StopState({
    required this.date,
    this.workers = const [],
    this.loading = true,
    this.error,
    this.worker,
    this.reason = 0,
    this.notes = '',
    this.sending = false,
  });

  RentalWorker? get picked => worker == null ? null : workers[worker!];

  bool get canSend => picked != null && !sending;

  StopState copyWith({
    List<RentalWorker>? workers,
    bool? loading,
    String? Function()? error,
    int? worker,
    DateTime? date,
    int? reason,
    String? notes,
    bool? sending,
  }) => StopState(
    workers: workers ?? this.workers,
    loading: loading ?? this.loading,
    error: error != null ? error() : this.error,
    worker: worker ?? this.worker,
    date: date ?? this.date,
    reason: reason ?? this.reason,
    notes: notes ?? this.notes,
    sending: sending ?? this.sending,
  );
}

/// M40: stop a rental worker from a date.
class StopCubit extends Cubit<StopState> {
  final RentalRepo _repo;

  static const reasons = ['no_need', 'worker_request', 'discipline'];

  StopCubit(this._repo) : super(StopState(date: DateTime.now()));

  Future<void> load() async {
    emit(state.copyWith(loading: true, error: () => null));
    final r = await _repo.workers(null);
    if (isClosed) return;
    r.when(
      success: (w) => emit(state.copyWith(workers: w, loading: false)),
      failure: (f) => emit(state.copyWith(loading: false, error: f.getAllError)),
    );
  }

  void pick(int i) => emit(state.copyWith(worker: i));
  void setDate(DateTime d) => emit(state.copyWith(date: d));
  void setReason(int i) => emit(state.copyWith(reason: i));
  void setNotes(String v) => emit(state.copyWith(notes: v));

  Future<ApiResult<String>> submit() async {
    emit(state.copyWith(sending: true));
    final notes = state.notes.trim();
    final r = await _repo.stop(
      state.picked!.id,
      DateFormat('yyyy-MM-dd').format(state.date),
      reasons[state.reason],
      notes.isEmpty ? null : notes,
    );
    if (!isClosed) emit(state.copyWith(sending: false));
    return r;
  }
}
