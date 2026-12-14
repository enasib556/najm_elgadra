import 'package:hr/core/networking/api_guard.dart';
import 'package:hr/core/networking/api_result.dart';
import 'package:hr/core/networking/api_service.dart';
import 'package:hr/core/networking/end_points.dart';
import 'package:hr/features/equipment/data/model/equipment.dart';

/// Equipment per site (`me/equipment*`).
class EquipmentRepo {
  final ApiService _api;

  EquipmentRepo(this._api);

  Future<ApiResult<List<Equipment>>> list() => guard(() async {
    final d = await _api.getData(endPoint: EndPoints.equipment);
    return objs(d is Map ? d['items'] : d).map(Equipment.fromJson).toList();
  });

  Future<ApiResult<void>> setDown(String id, bool down) => _post(EndPoints.equipmentStatus(id), {'down': down});

  Future<ApiResult<void>> release(String id) => _post(EndPoints.releaseEquipment(id), null);

  /// Loads [ids] on [projectId] from [from] (`yyyy-MM-dd`); answers the ids
  /// the server skipped (`data.skipped`: in maintenance / already there).
  /// [from] = `YYYY-MM-DD`, [time] = `HH:mm` (Riyadh wall clock).
  Future<ApiResult<List<String>>> assign(String projectId, String from, String time, List<String> ids) =>
      guard(() async {
        final body = {'projectId': projectId, 'from': from, 'time': time, 'ids': ids};
        final r = await _api.postRaw(endPoint: EndPoints.assignEquipment, data: body);
        final skipped = obj(r['data'])['skipped'];
        return [for (final x in (skipped as List? ?? const [])) (x is Map ? x['id'] ?? x['_id'] : x).toString()];
      });

  Future<ApiResult<void>> _post(String endPoint, Map<String, dynamic>? body) =>
      guard(() => _api.postRaw(endPoint: endPoint, data: body));
}
