import 'package:hr/core/helpers/formatters.dart';
import 'package:hr/core/networking/api_guard.dart';
import 'package:hr/core/networking/api_result.dart';
import 'package:hr/core/networking/api_service.dart';
import 'package:hr/core/networking/end_points.dart';
import 'package:hr/features/record/data/model/attendance_record.dart';

class RecordRepo {
  final ApiService _api;

  RecordRepo(this._api);

  /// Every page of [month] (`me/attendance?month=yyyy-MM`).
  Future<ApiResult<RecordMonth>> month(DateTime month) => guard(() async {
    final items = <AttendanceRecord>[];
    var counters = <String, dynamic>{};
    for (var page = 1; page < 10; page++) {
      final q = {'month': Fmt.month(month), 'page': page};
      final d = obj(await _api.getData(endPoint: EndPoints.attendance, query: q));
      items.addAll(objs(d['items']).map(AttendanceRecord.fromJson));
      counters = obj(obj(d['meta'])['counters']);
      if (obj(d['pagination'])['hasNext'] != true) break;
    }
    int n(String k) => (counters[k] as num?)?.toInt() ?? 0;
    items.sort((a, b) => b.dayKey.compareTo(a.dayKey));
    return RecordMonth(items, present: n('present'), late: n('late'), absent: n('absent'), leave: n('leave'));
  });
}
