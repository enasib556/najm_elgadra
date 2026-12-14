import 'package:hr/features/home/data/model/home_model.dart';
import 'package:hr/features/inbox/data/model/inbox_message.dart';
import 'package:hr/features/schedule/data/model/schedule_day.dart';

class HomeState {
  final bool loading;
  final String? error;
  final HomeModel? home;
  final ScheduleWeek? week;

  /// Latest circular for the banner.
  final InboxMessage? circular;

  const HomeState({this.loading = false, this.error, this.home, this.week, this.circular});
}
