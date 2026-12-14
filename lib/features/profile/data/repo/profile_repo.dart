import 'package:hr/core/app_features/session_cubit/project_model.dart';
import 'package:hr/core/networking/api_guard.dart';
import 'package:hr/core/networking/api_result.dart';
import 'package:hr/core/networking/api_service.dart';
import 'package:hr/core/networking/end_points.dart';
import 'package:hr/features/profile/data/model/profile_info.dart';

/// Profile extras (custody, documents) and assigned sites.
class ProfileRepo {
  final ApiService _api;

  ProfileRepo(this._api);

  Future<ApiResult<ProfileExtras>> extras() => guard(() async {
    final r = await Future.wait([
      _api.getData(endPoint: EndPoints.custody),
      _api.getData(endPoint: EndPoints.documents),
    ]);
    return ProfileExtras(custody: ProfileExtras.custodyFrom(r[0]), documents: ProfileExtras.documentsFrom(r[1]));
  });

  /// Sites; with a position the server adds `distance` and `inside`.
  Future<ApiResult<List<ProjectModel>>> projects({double? lat, double? lng}) => guard(() async {
    final q = {'lat': ?lat, 'lng': ?lng};
    final d = obj(await _api.getData(endPoint: EndPoints.projects, query: q));
    return objs(d['projects']).map(ProjectModel.fromJson).toList();
  });

  /// `me/avatar` with a JSON data-url (`photo`). Returns the new url if sent.
  Future<ApiResult<String?>> uploadAvatar(String dataUrl) => guard(() async {
    final d = obj(await _api.postData(endPoint: EndPoints.avatar, data: {'photo': dataUrl}));
    return (d['avatar'] ?? obj(d['user'])['avatar'])?.toString();
  });
}
