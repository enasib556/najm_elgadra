import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hr/features/home/data/repo/home_repo.dart';
import 'package:hr/features/home/logic/home_cubit/home_state.dart';
import 'package:hr/features/inbox/data/repo/inbox_repo.dart';
import 'package:hr/features/schedule/data/repo/schedule_repo.dart';

/// Shared by the three home screens; refreshed after every punch.
class HomeCubit extends Cubit<HomeState> {
  final HomeRepo _home;
  final ScheduleRepo _schedule;
  final InboxRepo _inbox;

  HomeCubit(this._home, this._schedule, this._inbox) : super(const HomeState());

  Future<void> load() async {
    emit(HomeState(loading: true, home: state.home, week: state.week, circular: state.circular));
    final homeF = _home.getHome(), weekF = _schedule.getWeek(), inboxF = _inbox.getInbox();
    final home = await homeF, week = await weekF, inbox = await inboxF;
    if (isClosed) return;
    emit(
      HomeState(
        home: home.when(success: (d) => d, failure: (_) => state.home),
        week: week.when(success: (d) => d, failure: (_) => state.week),
        circular: inbox.when(success: (p) => p.items.firstOrNull, failure: (_) => state.circular),
        error: home.when(success: (_) => null, failure: (f) => f.getAllError()),
      ),
    );
  }

  void reset() => emit(const HomeState());
}
