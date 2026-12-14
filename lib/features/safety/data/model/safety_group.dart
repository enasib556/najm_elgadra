/// A safety item group (e.g. boots) with optional sizes / types.
class SafetyGroup {
  final String name;
  final List<String>? variants;

  const SafetyGroup(this.name, this.variants);

  /// Concrete item names.
  List<String> get items => variants == null ? [name] : [for (final v in variants!) '$name $v'];

  /// Sizes (numbers) rather than kinds.
  bool get sized => variants != null && int.tryParse(variants!.first) != null;

  bool owns(String item) => item == name || item.startsWith('$name ');
}

/// The shelf (`GET me/safety/catalog`). Rows whose name ends in a size
/// ("حذاء سلامة 42") are grouped; boots without sizes get [sizes] and
/// helmets / vests get [kinds], so the size or kind is always chosen.
/// The built-in list is used until it loads.
abstract final class SafetyCatalog {
  static const List<String> sizes = ['40', '41', '42', '43', '44', '45'];
  static const List<String> kinds = ['عامل', 'مهندس'];

  static const List<SafetyGroup> fallback = [
    SafetyGroup('حذاء سيفتي عمال', sizes),
    SafetyGroup('حذاء سيفتي مراقبين', sizes),
    SafetyGroup('خوذة', kinds),
    SafetyGroup('فيست', kinds),
    SafetyGroup('نظارة واقية', null),
    SafetyGroup('قفازات عمل', null),
    SafetyGroup('كمامة', null),
  ];

  static List<SafetyGroup> groups = fallback;
  static Map<String, String> _ids = {};
  static Map<String, String> _en = {};

  /// Replaces the list with the server rows
  /// `{id, name, nameEn, variantLabel, variantOptions, …}`; the options
  /// decide the size / kind picker (older servers: guessed from the name).
  static void load(List<Map<String, dynamic>> rows) {
    if (rows.isEmpty) return;
    final byGroup = <String, List<String>?>{};
    final ids = <String, String>{}, en = <String, String>{};
    for (final r in rows) {
      final name = (r['name'] ?? '').toString().trim();
      if (name.isEmpty) continue;
      ids[name] = (r['id'] ?? r['_id'] ?? '').toString();
      if ((r['nameEn'] ?? '').toString().isNotEmpty) en[name] = r['nameEn'].toString();
      if (r['variantOptions'] is List) {
        final o = [for (final v in r['variantOptions'] as List) v.toString()];
        byGroup[name] = o.isEmpty ? null : o;
        continue;
      }
      final cut = name.lastIndexOf(' ');
      final size = cut > 0 ? name.substring(cut + 1) : '';
      if (int.tryParse(size) != null) {
        final g = name.substring(0, cut), e = en[name] ?? '';
        if (e.contains(' ')) en[g] = e.substring(0, e.lastIndexOf(' '));
        (byGroup[g] ??= []).add(size);
      } else {
        byGroup.putIfAbsent(name, () => _variantsFor(name));
      }
    }
    groups = [for (final e in byGroup.entries) SafetyGroup(e.key, e.value)];
    _ids = ids;
    _en = en;
  }

  static List<String>? _variantsFor(String name) {
    if (name.contains('حذاء') || name.toLowerCase().contains('boot')) return sizes;
    if (['خوذة', 'خوذه', 'فيست', 'سترة', 'سديري'].any(name.contains)) return kinds;
    return null;
  }

  static SafetyGroup byName(String name) => groups.firstWhere((g) => g.name == name);

  static SafetyGroup? _groupOf(String item) => groups.where((g) => g.owns(item)).firstOrNull;

  /// Server id of an item (its own row, else its group's row).
  static String? idOf(String item) {
    final id = _ids[item] ?? _ids[_groupOf(item)?.name ?? ''];
    return (id ?? '').isEmpty ? null : id;
  }

  /// The catalogue name without the size / kind ("حذاء سلامة 42" → "حذاء سلامة").
  static String baseOf(String item) => variantOf(item) == null ? item : _groupOf(item)!.name;

  /// The chosen size / kind of [item] ("42", "عامل"), if its group has them.
  static String? variantOf(String item) {
    final g = _groupOf(item);
    return g?.variants == null || item == g!.name ? null : item.substring(g.name.length + 1);
  }

  static String label(String item, String lang) {
    if (lang != 'en') return item;
    final g = _groupOf(item), v = variantOf(item);
    return _en[item] ?? (g != null && v != null && _en[g.name] != null ? '${_en[g.name]} $v' : item);
  }
}
