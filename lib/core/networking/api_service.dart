import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:flutter/foundation.dart';

import 'package:hr/core/constance/cache_variables.dart';
import 'package:hr/core/networking/api_logger.dart';
import 'package:hr/core/networking/end_points.dart';

/// Thin Dio wrapper: adds token + language, returns the `data` envelope.
class ApiService {
  final Dio dio;

  /// Called once when the server answers 401 (expired / invalid token).
  static VoidCallback? onUnauthorized;

  ApiService(this.dio) {
    dio.options = BaseOptions(
      baseUrl: EndPoints.baseUrl,
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 30),
      receiveDataWhenStatusError: true,
    );
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (o, h) {
          o.headers['Accept'] = 'application/json';
          o.headers['Accept-Language'] = VariablesCache.languageCode ?? 'ar';
          final token = VariablesCache.token;
          if (token != null) o.headers['Authorization'] = 'Bearer $token';
          h.next(o);
        },
        onError: (e, h) {
          final auth = e.requestOptions.path == EndPoints.login;
          if (e.response?.statusCode == 401 && !auth) onUnauthorized?.call();
          h.next(e);
        },
      ),
    );
    if (kDebugMode) {
      // auth/* carries the password and the token: logged masked instead.
      bool auth(RequestOptions o) => o.path.startsWith('auth/');
      dio.interceptors.add(PrettyDioLogger(requestBody: true, compact: true, filter: (o, _) => !auth(o)));
      dio.interceptors.add(ApiLogger(only: auth));
    }
  }

  dynamic _data(Response r) => r.data is Map ? (r.data as Map)['data'] : r.data;

  Future<dynamic> getData({required String endPoint, Map<String, dynamic>? query}) async =>
      _data(await dio.get(endPoint, queryParameters: query));

  Future<dynamic> postData({required String endPoint, dynamic data, Map<String, dynamic>? query}) async =>
      _data(await dio.post(endPoint, data: data, queryParameters: query));

  /// Like [postData] but returns the whole body (for the server `message`).
  Future<Map<String, dynamic>> postRaw({required String endPoint, dynamic data}) async =>
      Map<String, dynamic>.from((await dio.post(endPoint, data: data)).data as Map);
}
