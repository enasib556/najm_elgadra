import 'package:dio/dio.dart';

import 'package:hr/core/error/error.dart';
import 'package:hr/core/networking/api_result.dart';

/// Runs a repo call and maps any error to [ApiResult.failure].
Future<ApiResult<T>> guard<T>(Future<T> Function() run) async {
  try {
    return ApiResult.success(await run());
  } on DioException catch (e) {
    return ApiResult.failure(RemoteServerFailure.fromDioError(e));
  } catch (e) {
    return ApiResult.failure(RemoteServerFailure('تعذر قراءة رد الخادم', -1, 'PARSE_ERROR', '$e'));
  }
}

/// `Map<String, dynamic>` view of a JSON object (empty when null).
Map<String, dynamic> obj(Object? o) => o is Map ? Map<String, dynamic>.from(o) : <String, dynamic>{};

/// List of JSON objects (empty when null or not a list).
List<Map<String, dynamic>> objs(Object? o) => [
  if (o is List)
    for (final x in o) obj(x),
];
