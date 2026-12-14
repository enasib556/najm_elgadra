import 'package:hr/core/networking/api_guard.dart';
import 'package:hr/core/networking/api_result.dart';
import 'package:hr/core/networking/api_service.dart';
import 'package:hr/core/networking/end_points.dart';
import 'package:hr/features/rental/data/model/rental_worker.dart';

/// Rental labour (`me/rentals*`).
class RentalRepo {
  final ApiService _api;

  RentalRepo(this._api);

  Future<ApiResult<List<RentalWorker>>> workers(String? projectId) => guard(() async {
    final d = await _api.getData(endPoint: EndPoints.rentals, query: {'projectId': ?projectId});
    final items = d is Map ? d['items'] : d;
    return objs(items).map(RentalWorker.fromJson).toList();
  });

  /// Marks [userIds] present every day from [from] to [to] (`yyyy-MM-dd`).
  Future<ApiResult<String>> attendance(String projectId, String from, String to, List<String> userIds) =>
      _post(EndPoints.rentalAttendance, {'projectId': projectId, 'from': from, 'to': to, 'workers': userIds});

  Future<ApiResult<String>> stop(String workerId, String date, String reason, String? notes) =>
      _post(EndPoints.stopRental(workerId), {'date': date, 'reason': reason, 'notes': ?notes});

  /// Hires a man onto a site (`POST me/rentals`); signed like any request.
  Future<ApiResult<String>> add({
    required String projectId,
    required String name,
    required String job,
    required num dailyRate,
    required String startKey,
    String? iqama,
    String? nationality,
  }) => _post(EndPoints.rentals, {
    'projectId': projectId,
    'name': name,
    'job': job,
    'dailyRate': dailyRate,
    'startKey': startKey,
    'iqama': ?iqama,
    'nationality': ?nationality,
  });

  Future<ApiResult<String>> _post(String endPoint, Map<String, dynamic> body) => guard(() async {
    final r = await _api.postRaw(endPoint: endPoint, data: body);
    final d = obj(r['data']);
    return (d['code'] ?? r['message'] ?? '').toString();
  });
}
