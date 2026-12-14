import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hr/core/app_features/session_cubit/session_cubit.dart';
import 'package:hr/core/networking/api_result.dart';
import 'package:hr/features/rental/data/rental_repo.dart';
import 'package:hr/features/safety/data/model/safety_group.dart';
import 'package:hr/features/safety/data/safety_repo.dart';
import 'package:hr/features/safety/logic/safety_cubit/safety_state.dart';
import 'package:hr/features/team/logic/team_cubit/team_cubit.dart';

/// 3-step safety request: people → items (max 3 each) → review.
class SafetyCubit extends Cubit<SafetyState> {
  final TeamCubit _team;
  final SafetyRepo _shelf;
  final SessionCubit _session;
  final RentalRepo _rentals;

  SafetyCubit(this._team, this._shelf, this._session, this._rentals)
    : super(SafetyState(selected: _team.state.myCodes.take(3).toSet())) {
    _loadCatalog();
  }

  /// Swaps the built-in list for the storekeeper's shelf.
  Future<void> _loadCatalog() async {
    final r = await _shelf.catalog();
    r.when(success: SafetyCatalog.load, failure: (_) {});
    if (!isClosed) emit(state.copyWith());
  }

  static const int total = 3, maxItems = 3;

  void next() => emit(state.copyWith(step: state.step + 1, forward: true));

  void back() => emit(state.copyWith(step: state.step - 1, forward: false));

  /// The rental tab loads the site's rental men once (`GET me/rentals`).
  Future<void> setMode(int m) async {
    emit(state.copyWith(mode: m));
    if (m != 2 || state.rental != null) return;
    final projects = _session.state.user?.projects ?? const [];
    final r = await _rentals.workers(projects.isEmpty ? null : projects.first.id);
    if (isClosed) return;
    r.when(
      success: (w) => emit(state.copyWith(rental: w, rentalError: () => null)),
      failure: (f) => emit(state.copyWith(rental: const [], rentalError: f.getAllError)),
    );
  }

  void toggle(String code) {
    final s = {...state.selected};
    s.contains(code) ? s.remove(code) : s.add(code);
    emit(state.copyWith(selected: s));
  }

  /// Sized/typed groups open a variant row; others are added directly.
  /// Returns false when the person already has [maxItems].
  bool tapGroup(String code, String group) {
    final g = SafetyCatalog.byName(group);
    if (g.variants == null) return _toggleItem(code, group);
    final cur = state.open[code];
    emit(state.copyWith(open: {...state.open, code: cur == group ? null : group}));
    return true;
  }

  bool pickVariant(String code, String item) {
    final ok = _toggleItem(code, item);
    emit(state.copyWith(open: {...state.open, code: null}));
    return ok;
  }

  void remove(String code, String item) =>
      emit(state.copyWith(picks: {...state.picks, code: state.picksOf(code).where((i) => i != item).toList()}));

  bool _toggleItem(String code, String item) {
    final list = state.picksOf(code);
    if (list.contains(item)) {
      remove(code, item);
      return true;
    }
    if (list.length >= maxItems) return false;
    emit(
      state.copyWith(
        picks: {
          ...state.picks,
          code: [...list, item],
        },
      ),
    );
    return true;
  }

  /// `POST me/requests/safety`: ids when the shelf is loaded, else names.
  Future<ApiResult<SafetySent>> submit() async {
    emit(state.copyWith(sending: true));
    final projects = _session.state.user?.projects ?? const [];
    // `variants` carries the chosen size / kind of each item ("42", "عامل").
    Map<String, dynamic> row(String c) {
      final picks = state.picksOf(c);
      final ids = [for (final p in picks) SafetyCatalog.idOf(p)];
      final names = [for (final p in picks) SafetyCatalog.baseOf(p)];
      final variants = [
        for (final p in picks)
          if (SafetyCatalog.variantOf(p) case final v?)
            {'itemId': ?SafetyCatalog.idOf(p), 'item': SafetyCatalog.baseOf(p), 'value': v},
      ];
      final rental = c.startsWith(SafetyState.rentalPrefix);
      return {
        'userId': rental ? c.substring(SafetyState.rentalPrefix.length) : _team.byCode(c)?.id,
        if (rental) 'rental': true,
        // One or the other, never both (the server would count them twice).
        if (ids.every((i) => i != null)) 'itemIds': ids else 'items': names,
        if (variants.isNotEmpty) 'variants': variants,
      };
    }

    final r = await _shelf.order({
      if (projects.isNotEmpty) 'projectId': projects.first.id,
      'items': [for (final c in state.selected) row(c)],
    });
    if (!isClosed) emit(state.copyWith(sending: false));
    return r;
  }
}
