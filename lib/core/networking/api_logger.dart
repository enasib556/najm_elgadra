import 'dart:convert';
import 'dart:developer' as dev;

import 'package:dio/dio.dart';

/// Debug-only log of every request and response, auth included.
/// Passwords, tokens and the Authorization header are masked, and long
/// base64 data-urls (selfies, attachments) are cut short.
class ApiLogger extends Interceptor {
  static const _secret = {'password', 'currentPassword', 'newPassword', 'token'};
  static const _encoder = JsonEncoder.withIndent('  ');
  final _started = <RequestOptions, DateTime>{};

  /// Which requests to log (all when null).
  final bool Function(RequestOptions)? only;

  ApiLogger({this.only});

  bool _skip(RequestOptions o) => only != null && !only!(o);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final o = options;
    if (_skip(o)) return handler.next(o);
    _started[o] = DateTime.now();
    final headers = {
      for (final e in o.headers.entries) e.key: e.key.toLowerCase() == 'authorization' ? 'Bearer ***' : e.value,
    };
    _out('→ ${o.method} ${o.uri}', ['headers: ${_json(headers)}', if (o.data != null) 'body: ${_json(o.data)}']);
    handler.next(o);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    final r = response;
    if (_skip(r.requestOptions)) return handler.next(r);
    _out('← ${r.statusCode} ${r.requestOptions.method} ${r.requestOptions.uri} ${_ms(r.requestOptions)}', [
      _json(r.data),
    ]);
    handler.next(r);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final e = err;
    if (_skip(e.requestOptions)) return handler.next(e);
    final o = e.requestOptions;
    final r = e.response;
    _out('✖ ${r?.statusCode ?? e.type.name} ${o.method} ${o.uri} ${_ms(o)}', [
      if (r?.data != null) _json(r!.data) else '${e.message}',
    ]);
    handler.next(e);
  }

  String _ms(RequestOptions o) {
    final t = _started.remove(o);
    return t == null ? '' : '(${DateTime.now().difference(t).inMilliseconds} ms)';
  }

  /// `dart:developer` log is not cut at 1000 chars like `print` on Android.
  void _out(String head, List<String> lines) => dev.log([head, ...lines].join('\n'), name: 'API');

  String _json(Object? data) {
    final clean = _mask(data);
    try {
      return clean is String ? clean : _encoder.convert(clean);
    } catch (_) {
      return '$clean';
    }
  }

  Object? _mask(Object? v, [String? key]) {
    if (key != null && _secret.contains(key) && v != null) return '***';
    if (v is Map) return {for (final e in v.entries) '${e.key}': _mask(e.value, '${e.key}')};
    if (v is List) return [for (final x in v) _mask(x)];
    if (v is FormData) {
      return {
        'fields': {for (final f in v.fields) f.key: _mask(f.value, f.key)},
        'files': v.files.length,
      };
    }
    if (v is String && v.startsWith('data:') && v.length > 120) return '${v.substring(0, 60)}… (${v.length} chars)';
    return v;
  }
}
