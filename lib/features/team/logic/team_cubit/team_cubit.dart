import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hr/features/team/data/model/employee.dart';
import 'package:hr/features/team/data/repo/team_repo.dart';
import 'package:hr/features/team/logic/team_cubit/team_state.dart';

export 'package:hr/features/team/logic/team_cubit/team_state.dart';

/// Everyone on his sites (`me/team`), the whole company (`scope=all`) and
/// the men he picked as "with me" (`meta.picked`, saved by `POST me/team`).
class TeamCubit extends Cubit<TeamState> {
  final TeamRepo _repo;

  TeamCubit(this._repo) : super(const TeamState());

  Future<void> load() async {
    emit(state.copyWith(loading: true, error: () => null));
    final siteF = _repo.getTeam(), allF = _repo.getTeam(scope: 'all');
    final site = await siteF, all = await allF;
    if (isClosed) return;
    final s = site.when(success: (d) => d, failure: (_) => null);
    final next = TeamState(
      server: s?.items ?? state.server,
      all: all.when(success: (d) => d.items, failure: (_) => state.all),
    );
    final ids = s?.picked;
    emit(
      TeamState(
        server: next.server,
        all: next.all,
        // Server ids -> codes; nothing saved yet = the site team.
        picked: ids == null || ids.isEmpty
            ? null
            : {
                for (final e in next.everyone)
                  if (ids.contains(e.id)) e.code,
              },
        error: site.when(success: (_) => null, failure: (f) => f.getAllError()),
      ),
    );
  }

  /// Loads once; later calls are no-ops unless [force].
  Future<void> ensure({bool force = false}) async {
    if (force || (state.empty && !state.loading)) await load();
  }

  /// Adds / removes [code] from "with me" (saved by [save]).
  void toggle(String code) {
    final p = {...state.myCodes};
    p.contains(code) ? p.remove(code) : p.add(code);
    emit(state.copyWith(picked: p, dirty: true));
  }

  /// Saves the pick. When the server refuses someone who is not on his
  /// sites (`USER_NOT_ON_YOUR_SITE`), those men are taken out of the pick
  /// and it is saved again. Answers the error (or null) and how many left.
  Future<({String? error, int dropped})> save() async {
    var r = await _repo.save(_ids());
    var dropped = 0;
    final offSite = r.when(success: (_) => false, failure: (f) => f.code == 'USER_NOT_ON_YOUR_SITE');
    if (offSite && !isClosed) {
      final onSite = {for (final e in state.server) e.code};
      final keep = state.myCodes.where(onSite.contains).toSet();
      dropped = state.myCodes.length - keep.length;
      emit(state.copyWith(picked: keep));
      r = await _repo.save(_ids());
    }
    final err = r.when(success: (_) => null, failure: (f) => f.getAllError());
    if (err == null && !isClosed) emit(state.copyWith(dirty: false));
    return (error: err, dropped: dropped);
  }

  List<String> _ids() => [for (final c in state.myCodes) ?state.byCode(c)?.id];

  void reset() => emit(const TeamState());

  Employee? byCode(String code) => state.byCode(code);
}
