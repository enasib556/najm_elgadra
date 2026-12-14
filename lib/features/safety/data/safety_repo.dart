import 'package:hr/core/networking/api_guard.dart';
import 'package:hr/core/networking/api_result.dart';
import 'package:hr/core/networking/api_service.dart';
import 'package:hr/core/networking/end_points.dart';

/// A sent safety order: its code and the server's `data.warnings`
/// (a man asking again inside the reissue period, an item out of stock).
class SafetySent {
  final String code;
  final List<String> warnings;

  const SafetySent(this.code, this.warnings);
}

/// `GET me/safety/catalog` (the storekeeper's shelf) and the order itself.
class SafetyRepo {
  final ApiService _api;

  SafetyRepo(this._api);

  Future<ApiResult<List<Map<String, dynamic>>>> catalog() => guard(() async {
    final d = await _api.getData(endPoint: EndPoints.safetyCatalog);
    return objs(d is List ? d : obj(d)['items']);
  });

  Future<ApiResult<SafetySent>> order(Map<String, dynamic> body) => guard(() async {
    final r = await _api.postRaw(endPoint: EndPoints.safety, data: body);
    final d = obj(r['data']);
    final code = (d['code'] ?? obj(d['request'])['code'] ?? r['message'] ?? '').toString();
    final w = d['warnings'];
    return SafetySent(code, [
      if (w is List)
        for (final x in w) ?_text(x),
    ]);
  });

  /// A warning is a plain string or `{message | text | reason, …}`.
  static String? _text(Object? x) {
    if (x is String) return x.trim().isEmpty ? null : x;
    final m = obj(x);
    final t = m['message'] ?? m['text'] ?? m['reason'];
    if (t != null) return t.toString();
    final parts = [
      for (final v in m.values)
        if (v is String && v.isNotEmpty) v,
    ];
    return parts.isEmpty ? null : parts.join(' · ');
  }
}
