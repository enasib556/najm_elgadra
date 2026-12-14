import 'package:flutter/material.dart' show TimeOfDay;
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hr/core/app_features/session_cubit/session_cubit.dart';
import 'package:hr/core/helpers/formatters.dart';
import 'package:hr/core/networking/api_result.dart';
import 'package:hr/core/services/camera_service.dart';
import 'package:hr/features/manual_attendance/logic/manual_cubit/manual_state.dart';
import 'package:hr/features/requests/data/repo/requests_repo.dart';
import 'package:hr/features/team/logic/team_cubit/team_cubit.dart';

/// 4-step manual attendance wizard → `POST me/requests/manual`.
class ManualCubit extends Cubit<ManualState> {
  final RequestsRepo _repo;
  final SessionCubit _session;
  final TeamCubit _team;
  final CameraService _camera;

  ManualCubit(this._repo, this._session, this._team, this._camera)
    : super(ManualState(day: DateTime.now(), inTime: TimeOfDay.now(), outTime: TimeOfDay.now()));

  static const int total = 4;

  /// Server values for the movement segments and the reason chips.
  static const movements = ['in', 'out', 'both'];
  static const reasons = [
    'device_broken',
    'no_internet',
    'wrong_location',
    'no_smartphone',
    'window_closed',
    'external_task',
    'training',
    'permission',
    'other',
  ];

  /// Preselects the only site; people are picked by hand (or "select all").
  Future<void> start() async {
    final p = _session.state.user?.projects ?? const [];
    if (p.length == 1) emit(state.copyWith(projectId: p.first.id));
    await _team.ensure();
  }

  void selectAll(Set<String> codes, bool select) =>
      emit(state.copyWith(selected: select ? {...state.selected, ...codes} : state.selected.difference(codes)));

  void next() => emit(state.copyWith(step: state.step + 1, forward: true));

  void back() => emit(state.copyWith(step: state.step - 1, forward: false));

  void toggle(String code) {
    final s = {...state.selected};
    s.contains(code) ? s.remove(code) : s.add(code);
    emit(state.copyWith(selected: s));
  }

  void setType(int i) => emit(state.copyWith(type: i));

  void setReason(int i) => emit(state.copyWith(reason: i));

  void setProject(String id) => emit(state.copyWith(projectId: id));

  void setDay(DateTime d) => emit(state.copyWith(day: d));

  void setIn(TimeOfDay t) => emit(state.copyWith(inTime: t));

  void setOut(TimeOfDay t) => emit(state.copyWith(outTime: t));

  void setNotes(String v) => emit(state.copyWith(notes: v));

  /// Opens the back camera for the proof photo.
  Future<void> takePhoto() async {
    final f = await _camera.takePhoto();
    if (f != null && !isClosed) emit(state.copyWith(photo: f));
  }

  /// Day + time; an out time before the in time falls on the next day.
  DateTime _at(TimeOfDay t, {bool afterIn = false}) {
    final d = state.day;
    var at = DateTime(d.year, d.month, d.day, t.hour, t.minute);
    if (afterIn && state.needsIn && !at.isAfter(_at(state.inTime))) at = at.add(const Duration(days: 1));
    return at;
  }

  Future<ApiResult<String>> submit() async {
    emit(state.copyWith(sending: true));
    final users = [for (final c in state.selected) ?_team.state.byCode(c)?.id];
    final r = await _repo.manual(
      users: users,
      dayKey: Fmt.key(state.day),
      projectId: state.projectId ?? '',
      movement: movements[state.type],
      reason: reasons[state.reason],
      checkInAt: state.needsIn ? _at(state.inTime) : null,
      checkOutAt: state.needsOut ? _at(state.outTime, afterIn: true) : null,
      notes: state.notes.trim(),
      attachments: [if (state.photo != null) await CameraService.dataUrl(state.photo!)],
    );
    if (!isClosed) emit(state.copyWith(sending: false));
    return r;
  }
}
