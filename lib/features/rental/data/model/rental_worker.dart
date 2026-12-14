/// Rental (outsourced) worker on the attendance sheet (`GET me/rentals`).
class RentalWorker {
  final String id;
  final String name;
  final String job;
  final bool present;

  /// Last recorded at another site ([dupSite]) on [dupDate]. Locks him only
  /// when that day falls inside the chosen range (see `RentalState.dupIn`).
  final String? dupDate;
  final String? dupSite;

  /// Rental start, e.g. "3/9" (for the stop screen).
  final String? since;

  /// `active`, or `pending` while his appointment is still being signed.
  final String status;

  const RentalWorker(
    this.id,
    this.name,
    this.job, {
    this.present = false,
    this.dupDate,
    this.dupSite,
    this.since,
    this.status = 'active',
  });

  bool get pending => status == 'pending';

  /// [dupDate] as a day (`yyyy-MM-dd`, or `dd-MM-yyyy`).
  DateTime? get dupDay {
    final s = dupDate;
    if (s == null) return null;
    final iso = DateTime.tryParse(s);
    if (iso != null) return DateTime(iso.year, iso.month, iso.day);
    final p = s.split(RegExp(r'[-/]'));
    if (p.length != 3) return null;
    final d = int.tryParse(p[0]), m = int.tryParse(p[1]), y = int.tryParse(p[2]);
    return d == null || m == null || y == null ? null : DateTime(y, m, d);
  }

  factory RentalWorker.fromJson(Map<String, dynamic> j) => RentalWorker(
    '${j['id'] ?? j['_id'] ?? ''}',
    '${j['name'] ?? j['nameAr'] ?? ''}',
    '${j['job'] ?? j['jobTitle'] ?? ''}',
    present: j['present'] == true,
    dupDate: j['dupDate']?.toString(),
    dupSite: j['dupSite']?.toString(),
    since: j['since']?.toString(),
    status: (j['status'] ?? 'active').toString(),
  );

  String get initials => name.length < 2 ? name : name.substring(0, 2);

  RentalWorker withPresent(bool v) =>
      RentalWorker(id, name, job, present: v, dupDate: dupDate, dupSite: dupSite, since: since, status: status);
}
