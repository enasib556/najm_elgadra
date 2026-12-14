/// mode: 0 Friday, 1 occasion, 2 hours.
class ExtrasState {
  final int mode;
  final DateTime day;
  final Set<String> selected;
  final Map<String, double> hours;

  /// Project id.
  final String? site;
  final bool sending;

  const ExtrasState({
    required this.day,
    required this.selected,
    this.mode = 0,
    this.hours = const {},
    this.site,
    this.sending = false,
  });

  static const double defaultHours = 3;

  double hoursOf(String code) => hours[code] ?? defaultHours;

  double get totalHours => selected.fold(0, (t, c) => t + hoursOf(c));

  bool get canSend => selected.isNotEmpty && site != null && !sending;

  ExtrasState copyWith({
    int? mode,
    DateTime? day,
    Set<String>? selected,
    Map<String, double>? hours,
    String? site,
    bool? sending,
  }) => ExtrasState(
    mode: mode ?? this.mode,
    day: day ?? this.day,
    selected: selected ?? this.selected,
    hours: hours ?? this.hours,
    site: site ?? this.site,
    sending: sending ?? this.sending,
  );
}
