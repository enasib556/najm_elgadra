import 'package:hr/core/app_features/session_cubit/project_model.dart';
import 'package:hr/core/app_features/session_cubit/user_role.dart';

/// The signed-in person, from `auth/login` and `auth/me`.
class UserModel {
  final String id;
  final String code;
  final String name;
  final String? nameEn;
  final UserRole role;
  final String? jobTitle;
  final String? department;
  final String? accountNumber;
  final String? identityNumber;
  final String? avatar;
  final bool mustChangePassword;
  final String deviceStatus;
  final String? shiftName;
  final int graceMinutes;
  final int punchWindowHours;
  final List<ProjectModel> projects;
  final List<String> permissions;

  const UserModel({
    required this.id,
    required this.code,
    required this.name,
    required this.role,
    this.nameEn,
    this.jobTitle,
    this.department,
    this.accountNumber,
    this.identityNumber,
    this.avatar,
    this.mustChangePassword = false,
    this.deviceStatus = 'none',
    this.shiftName,
    this.graceMinutes = 0,
    this.punchWindowHours = 0,
    this.projects = const [],
    this.permissions = const [],
  });

  factory UserModel.fromJson(Map<String, dynamic> j, [List<dynamic>? permissions]) => UserModel(
    id: (j['id'] ?? j['_id'] ?? '').toString(),
    code: (j['code'] ?? '').toString(),
    name: (j['name'] ?? '').toString(),
    nameEn: j['nameEn'] as String?,
    role: roleFrom(j['role']),
    jobTitle: j['jobTitle'] as String?,
    department: j['department'] as String?,
    accountNumber: j['accountNumber'] as String?,
    identityNumber: j['identityNumber'] as String?,
    avatar: j['avatar'] as String?,
    mustChangePassword: j['mustChangePassword'] == true,
    deviceStatus: ((j['device'] as Map?)?['status'] ?? 'none').toString(),
    shiftName: (j['shift'] as Map?)?['name'] as String?,
    graceMinutes: ((j['shift'] as Map?)?['graceMinutes'] as num?)?.toInt() ?? 0,
    punchWindowHours: ((j['shift'] as Map?)?['punchWindowHours'] as num?)?.toInt() ?? 0,
    projects: [
      for (final p in (j['projects'] as List? ?? const [])) ProjectModel.fromJson(Map<String, dynamic>.from(p)),
    ],
    permissions: [for (final p in permissions ?? const []) p.toString()],
  );

  static UserRole roleFrom(Object? r) => switch (r) {
    'engineer' => UserRole.engineer,
    'supervisor' => UserRole.supervisor,
    _ => UserRole.employee,
  };

  String displayName(String lang) => lang == 'en' && (nameEn ?? '').isNotEmpty ? nameEn! : name;

  /// Avatar initials: first letter of the first two words (`م.` dropped).
  String get initials => initialsOf(name);

  static String initialsOf(String name) {
    final w = name.replaceAll('م.', '').trim().split(RegExp(r'\s+')).where((x) => x.isNotEmpty).toList();
    if (w.isEmpty) return '';
    return w.length == 1 ? w.first.substring(0, w.first.length.clamp(0, 2)) : '${w[0][0]}${w[1][0]}';
  }

  bool can(String permission) => permissions.contains(permission);
}
