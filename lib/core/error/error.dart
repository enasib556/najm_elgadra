import 'package:dio/dio.dart';

import 'package:hr/core/constance/cache_variables.dart';

abstract class AppFailure {
  final String message;
  final int? statusCode;

  /// Server error code, e.g. `OUTSIDE_PROJECT_RANGE`, `VALIDATION_ERROR`.
  final String? code;

  /// `errors` from the server: field list (422) or the punch checks (400).
  final dynamic errors;

  const AppFailure(this.message, [this.statusCode, this.code, this.errors]);

  /// Every validation message in one text, or [message].
  String getAllError() {
    final e = errors;
    // `device_id` rows carry the id itself as "message", not a sentence.
    final device = e is List && e.isNotEmpty && e.first is Map && (e.first as Map)['field'] == 'device_id';
    if (!device && e is List && e.isNotEmpty && e.first is Map && (e.first as Map).containsKey('field')) {
      return e.map((x) => (x as Map)['message']).whereType<String>().join('\n');
    }
    if (e is Map && e.isNotEmpty) {
      return e.entries.map((x) => x.value is List ? (x.value as List).join(', ') : '${x.value}').join('\n');
    }
    return message;
  }
}

class RemoteServerFailure extends AppFailure {
  const RemoteServerFailure(super.message, [super.statusCode, super.code, super.errors]);

  bool get isNetwork => statusCode == 0 || statusCode == 408;
  bool get isUnauthorized => statusCode == 401;

  factory RemoteServerFailure.fromDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const RemoteServerFailure('انتهت مهلة الاتصال، حاول مرة أخرى', 408, 'TIMEOUT');
      case DioExceptionType.connectionError:
        return const RemoteServerFailure('لا يوجد اتصال بالإنترنت', 0, 'NO_INTERNET');
      default:
        if (e.response != null) return RemoteServerFailure.fromResponse(e.response!.statusCode, e.response!.data);
        return const RemoteServerFailure('لا يوجد اتصال بالإنترنت', 0, 'NO_INTERNET');
    }
  }

  factory RemoteServerFailure.fromResponse(int? statusCode, dynamic response) {
    String? message;
    String? code;
    dynamic errors;
    if (response is Map) {
      final m = response['message'];
      if (m is String && m.trim().isNotEmpty) message = m.trim();
      code = response['code']?.toString();
      errors = response['errors'];
    }
    final fallback = switch (statusCode ?? 0) {
      401 => 'انتهت الجلسة، سجّل الدخول من جديد',
      403 => 'غير مسموح بهذا الإجراء',
      404 => 'العنصر غير موجود',
      >= 500 => 'خطأ في الخادم، حاول لاحقًا',
      _ => 'حدث خطأ، حاول مرة أخرى',
    };
    // A route missing on this server build.
    if (code == 'ROUTE_NOT_FOUND') message = VariablesCache.languageCode == 'en' ? _soonEn : _soonAr;
    return RemoteServerFailure(message ?? fallback, statusCode, code, errors);
  }

  static const _soonAr = 'هذه الخدمة بانتظار تفعيلها من الخادم';
  static const _soonEn = 'This service is waiting to be enabled on the server';

  bool get isPendingRoute => code == 'ROUTE_NOT_FOUND';
}
