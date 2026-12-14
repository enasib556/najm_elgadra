import 'package:flutter/material.dart' show DateUtils;
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hr/core/helpers/formatters.dart';
import 'package:hr/core/networking/api_result.dart';
import 'package:hr/core/networking/end_points.dart';
import 'package:hr/features/extras/logic/extras_cubit/extras_state.dart';
import 'package:hr/features/requests/data/repo/requests_repo.dart';
import 'package:hr/features/team/logic/team_cubit/team_cubit.dart';

/// Extras (Friday / occasion / hours) → `POST me/requests/extras`.
class ExtrasCubit extends Cubit<ExtrasState> {
  final TeamCubit _team;
  final RequestsRepo _repo;

  ExtrasCubit(this._team, this._repo)
    : super(ExtrasState(day: DateUtils.dateOnly(DateTime.now()), selected: _team.state.myCodes));

  static const modes = ['friday', 'occasion', 'hours'];

  void setMode(int m) => emit(state.copyWith(mode: m));

  void setDay(DateTime d) => emit(state.copyWith(day: d));

  void setSite(String id) => emit(state.copyWith(site: id));

  void selectTeam() => emit(state.copyWith(selected: {...state.selected, ..._team.state.myCodes}));

  void toggle(String code) {
    final s = {...state.selected};
    s.contains(code) ? s.remove(code) : s.add(code);
    emit(state.copyWith(selected: s));
  }

  /// ±0.5 h, clamped to 0.5…12.
  void stepHours(String code, int dir) {
    final h = (state.hoursOf(code) + dir * .5).clamp(.5, 12).toDouble();
    emit(state.copyWith(hours: {...state.hours, code: h}));
  }

  Future<ApiResult<String>> submit() async {
    emit(state.copyWith(sending: true));
    final r = await _repo.sheet(EndPoints.extras, {
      'type': modes[state.mode],
      'dayKey': Fmt.key(state.day),
      'projectId': state.site,
      'items': [
        for (final c in state.selected)
          {'userId': _team.state.byCode(c)?.id, if (state.mode == 2) 'hours': state.hoursOf(c)},
      ],
    });
    if (!isClosed) emit(state.copyWith(sending: false));
    return r;
  }
}
