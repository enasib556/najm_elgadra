import 'package:hr/core/networking/api_guard.dart';
import 'package:hr/core/networking/api_result.dart';
import 'package:hr/core/networking/api_service.dart';
import 'package:hr/core/networking/end_points.dart';
import 'package:hr/features/schedule/data/model/schedule_day.dart';

class ScheduleRepo {
  final ApiService _api;

  ScheduleRepo(this._api);

  /// The current week laid out from the person's shift.
  Future<ApiResult<ScheduleWeek>> getWeek() =>
      guard(() async => ScheduleWeek.fromJson(obj(await _api.getData(endPoint: EndPoints.schedule))));
}
