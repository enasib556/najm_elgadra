import 'package:hr/core/app_features/session_cubit/user_model.dart';
import 'package:hr/core/networking/api_guard.dart';

/// A person from `GET me/team` (pickers, team lists).
class Employee {
  final String id;
  final String name;
  final String? nameEn;
  final String code;
  final String job;

  /// Today's attendance state: `waiting` · `present` · `late` · `absent` …
  final String? today;

  const Employee({
    required this.id,
    required this.name,
    required this.code,
    required this.job,
    this.nameEn,
    this.today,
  });

  factory Employee.fromJson(Map<String, dynamic> j) => Employee(
    id: (j['_id'] ?? j['id'] ?? '').toString(),
    name: (j['name'] ?? '').toString(),
    nameEn: j['nameEn'] as String?,
    code: (j['code'] ?? '').toString(),
    job: (j['jobTitle'] ?? '').toString(),
    today: obj(j['today'])['status'] as String?,
  );

  String get initials => UserModel.initialsOf(name);

  String displayName(String lang) => lang == 'en' && (nameEn ?? '').isNotEmpty ? nameEn! : name;

  bool matches(String q) =>
      q.isEmpty ||
      name.contains(q) ||
      (nameEn ?? '').toLowerCase().contains(q.toLowerCase()) ||
      code.toLowerCase().contains(q.toLowerCase());
}
