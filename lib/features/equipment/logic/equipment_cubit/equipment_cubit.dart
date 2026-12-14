import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import 'package:hr/core/app_features/session_cubit/session_cubit.dart';
import 'package:hr/core/networking/api_result.dart';
import 'package:hr/features/equipment/data/equipment_repo.dart';
import 'package:hr/features/equipment/data/model/equipment.dart';
import 'package:hr/features/equipment/logic/equipment_cubit/equipment_state.dart';

export 'package:hr/features/equipment/logic/equipment_cubit/equipment_state.dart';

/// M45: equipment per site — faults, release, load new.
class EquipmentCubit extends Cubit<EquipmentState> {
  final EquipmentRepo _repo;

  EquipmentCubit(this._repo, SessionCubit session)
    : super(EquipmentState(from: DateTime.now(), site: session.state.user?.projects.firstOrNull?.id));

  Future<void> load() async {
    emit(state.copyWith(loading: true, error: () => null));
    final r = await _repo.list();
    if (isClosed) return;
    r.when(
      success: (items) => emit(state.copyWith(items: items, loading: false)),
      failure: (f) => emit(state.copyWith(loading: false, error: f.getAllError)),
    );
  }

  void setSite(String id) => emit(state.copyWith(site: id, selected: {}));

  /// [from] holds the date and the time of day together.
  void setFrom(DateTime d) =>
      emit(state.copyWith(from: DateTime(d.year, d.month, d.day, state.from.hour, state.from.minute)));

  void setTime(TimeOfDay t) {
    final f = state.from;
    emit(state.copyWith(from: DateTime(f.year, f.month, f.day, t.hour, t.minute)));
  }

  void toggleSelect(String id) {
    final s = {...state.selected};
    s.contains(id) ? s.remove(id) : s.add(id);
    emit(state.copyWith(selected: s));
  }

  /// Flips the fault flag; returns the failure, or null on success.
  Future<ApiResult<void>> toggleDown(Equipment e) =>
      _act(_repo.setDown(e.id, !e.down), (x) => x.id == e.id ? x.copyWith(down: !e.down) : x);

  Future<ApiResult<void>> release(Equipment e) =>
      _act(_repo.release(e.id), (x) => x.id == e.id ? x.copyWith(site: () => null) : x);

  /// Names the server skipped on the last [assign].
  List<String> skipped = const [];

  /// Loads the picked machines, then re-reads the list (some may be skipped).
  Future<ApiResult<void>> assign() async {
    final from = DateFormat('yyyy-MM-dd', 'en').format(state.from);
    final time = DateFormat('HH:mm', 'en').format(state.from);
    emit(state.copyWith(sending: true));
    final r = await _repo.assign(state.site!, from, time, state.selected.toList());
    if (isClosed) return r;
    skipped = r.when(
      success: (ids) => [
        for (final e in state.items)
          if (ids.contains(e.id)) e.name,
      ],
      failure: (_) => const [],
    );
    emit(
      state.copyWith(
        sending: false,
        selected: r.when(success: (_) => {}, failure: (_) => null),
      ),
    );
    if (r.when(success: (_) => true, failure: (_) => false)) await load();
    return r;
  }

  Future<ApiResult<void>> _act(Future<ApiResult<void>> call, Equipment Function(Equipment) f) async {
    emit(state.copyWith(sending: true));
    final r = await call;
    if (isClosed) return r;
    r.when(
      success: (_) => emit(state.copyWith(sending: false, items: [for (final e in state.items) f(e)])),
      failure: (_) => emit(state.copyWith(sending: false)),
    );
    return r;
  }
}
