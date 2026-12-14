/// A work site (`project`) the person is assigned to.
class ProjectModel {
  final String id;
  final String name;
  final String? nameEn;
  final String? area;
  final double radius;
  final double? lat;
  final double? lng;
  final bool locked;

  /// Only from `/me/projects?lat&lng`.
  final double? distance;
  final bool? inside;

  const ProjectModel({
    required this.id,
    required this.name,
    this.nameEn,
    this.area,
    this.radius = 0,
    this.lat,
    this.lng,
    this.locked = false,
    this.distance,
    this.inside,
  });

  factory ProjectModel.fromJson(Map<String, dynamic> j) {
    final loc = j['location'] as Map?;
    return ProjectModel(
      id: (j['id'] ?? j['_id'] ?? '').toString(),
      name: (j['name'] ?? '').toString(),
      nameEn: j['nameEn'] as String?,
      area: j['area'] as String?,
      radius: (j['radius'] as num?)?.toDouble() ?? 0,
      lat: (loc?['lat'] as num?)?.toDouble(),
      lng: (loc?['lng'] as num?)?.toDouble(),
      locked: j['locked'] == true,
      distance: (j['distance'] as num?)?.toDouble(),
      inside: j['inside'] as bool?,
    );
  }

  String label(String lang) => lang == 'en' && (nameEn ?? '').isNotEmpty ? nameEn! : name;
}
