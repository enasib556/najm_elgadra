import 'package:hr/core/helpers/formatters.dart';
import 'package:hr/core/networking/api_guard.dart';
import 'package:hr/core/networking/api_result.dart';
import 'package:hr/core/networking/api_service.dart';
import 'package:hr/core/networking/end_points.dart';
import 'package:hr/features/punch/data/model/punch_site.dart';

class PunchRepo {
  final ApiService _api;

  PunchRepo(this._api);

  Future<ApiResult<PunchContext>> context(double lat, double lng) => guard(() async {
    final d = await _api.getData(endPoint: EndPoints.punchContext, query: {'lat': lat, 'lng': lng});
    return PunchContext.fromJson(obj(d));
  });

  /// [out] = punch out. [selfie] = `data:image/jpeg;base64,…`.
  Future<ApiResult<PunchResult>> punch({
    required bool out,
    required double lat,
    required double lng,
    required double accuracy,
    required String deviceId,
    String? selfie,
  }) => guard(() async {
    final r = await _api.postRaw(
      endPoint: out ? EndPoints.punchOut : EndPoints.punchIn,
      data: {'lat': lat, 'lng': lng, 'accuracy': accuracy, 'deviceId': deviceId, 'selfie': selfie},
    );
    final d = obj(r['data']), a = obj(d['attendance']);
    return PunchResult(
      (r['message'] ?? '').toString(),
      at: Fmt.parse(out ? a['checkOutAt'] : a['checkInAt']),
      status: a['status'] as String?,
      lateMinutes: (a['lateMinutes'] as num?)?.toInt() ?? 0,
      workedMinutes: (a['workedMinutes'] as num?)?.toInt() ?? 0,
      project: obj(d['project'])['name'] as String?,
    );
  });
}
