/// A piece of equipment (`GET me/equipment`); [site] is the project id it is on.
class Equipment {
  final String id;
  final String code;
  final String name;
  final String? site;
  final String? from;
  final bool down;

  const Equipment(this.id, this.code, this.name, {this.site, this.from, this.down = false});

  factory Equipment.fromJson(Map<String, dynamic> j) => Equipment(
    '${j['id'] ?? j['_id'] ?? ''}',
    '${j['code'] ?? ''}',
    '${j['name'] ?? j['nameAr'] ?? ''}',
    site: j['projectId']?.toString(),
    from: j['from']?.toString(),
    down: j['down'] == true || j['status'] == 'down',
  );

  Equipment copyWith({String? Function()? site, String? from, bool? down}) => Equipment(
    id,
    code,
    name,
    site: site != null ? site() : this.site,
    from: from ?? this.from,
    down: down ?? this.down,
  );
}
