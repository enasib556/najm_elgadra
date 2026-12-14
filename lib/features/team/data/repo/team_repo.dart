import 'package:hr/core/networking/api_guard.dart';
import 'package:hr/core/networking/api_result.dart';
import 'package:hr/core/networking/api_service.dart';
import 'package:hr/core/networking/end_points.dart';
import 'package:hr/features/team/data/model/employee.dart';

/// One scope of `GET me/team`, with the ids he saved (`meta.picked`).
class TeamPage {
  final List<Employee> items;
  final List<String>? picked;

  const TeamPage(this.items, this.picked);
}

class TeamRepo {
  final ApiService _api;

  /// The signed-in person's id: he is never listed in his own team.
  final String? Function()? _selfId;

  TeamRepo(this._api, [this._selfId]);

  /// [scope] = `site` (everyone on his sites) · `all` (the company) · `picked`.
  Future<ApiResult<TeamPage>> getTeam({String scope = 'site'}) => guard(() async {
    final out = <Employee>[];
    List<String>? picked;
    for (var page = 1; page < 20; page++) {
      final d = obj(await _api.getData(endPoint: EndPoints.team, query: {'page': page, 'scope': scope}));
      // Neither the owner nor the man himself is on his team.
      final self = _selfId?.call();
      out.addAll(
        objs(d['items'])
            .where((j) => !_isOwner(j) && (self == null || (j['_id'] ?? j['id'])?.toString() != self))
            .map(Employee.fromJson),
      );
      final p = obj(d['meta'])['picked'];
      if (p is List) picked = [for (final x in p) (x is Map ? x['_id'] ?? x['id'] : x).toString()];
      if (obj(d['pagination'])['hasNext'] != true) break;
    }
    return TeamPage(out, picked);
  });

  static bool _isOwner(Map<String, dynamic> j) {
    final r = j['role'];
    final key = (r is Map ? r['key'] ?? r['name'] ?? r['slug'] : r)?.toString().toLowerCase();
    // Fallback when a row carries no `role`: the owner account's own titles.
    return key == 'owner' || j['isOwner'] == true || j['jobTitle'] == 'مالك النظام' || j['nameEn'] == 'System Owner';
  }

  /// Saves "the men I look after" on the account (`POST me/team`).
  Future<ApiResult<void>> save(List<String> userIds) =>
      guard(() => _api.postRaw(endPoint: EndPoints.team, data: {'userIds': userIds}));
}
