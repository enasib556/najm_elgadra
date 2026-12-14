import 'package:hr/core/networking/api_guard.dart';
import 'package:hr/core/networking/api_result.dart';
import 'package:hr/core/networking/api_service.dart';
import 'package:hr/core/networking/end_points.dart';
import 'package:hr/features/home/data/model/home_model.dart';

class HomeRepo {
  final ApiService _api;

  HomeRepo(this._api);

  Future<ApiResult<HomeModel>> getHome() =>
      guard(() async => HomeModel.fromJson(obj(await _api.getData(endPoint: EndPoints.home))));
}
