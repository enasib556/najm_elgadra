import 'package:hr/features/equipment/data/model/equipment.dart';

class EquipmentState {
  final List<Equipment> items;
  final bool loading;
  final String? error;

  /// Selected project id.
  final String? site;
  final Set<String> selected;
  final DateTime from;
  final bool sending;

  const EquipmentState({
    required this.from,
    this.items = const [],
    this.loading = true,
    this.error,
    this.site,
    this.selected = const {},
    this.sending = false,
  });

  List<Equipment> get onSite => items.where((e) => site != null && e.site == site).toList();

  List<Equipment> get free => items.where((e) => e.site == null).toList();

  EquipmentState copyWith({
    List<Equipment>? items,
    bool? loading,
    String? Function()? error,
    String? site,
    Set<String>? selected,
    DateTime? from,
    bool? sending,
  }) => EquipmentState(
    items: items ?? this.items,
    loading: loading ?? this.loading,
    error: error != null ? error() : this.error,
    site: site ?? this.site,
    selected: selected ?? this.selected,
    from: from ?? this.from,
    sending: sending ?? this.sending,
  );
}
