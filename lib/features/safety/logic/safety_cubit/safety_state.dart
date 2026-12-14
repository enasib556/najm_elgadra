import 'package:hr/features/rental/data/model/rental_worker.dart';

/// mode: 0 my team, 1 all employees, 2 rental labor.
/// Rental men are selected as `r:<id>` so they never clash with codes.
class SafetyState {
  static const rentalPrefix = 'r:';

  final int step;
  final bool forward;
  final int mode;
  final Set<String> selected;
  final Map<String, List<String>> picks;
  final Map<String, String?> open;
  final bool sending;

  /// Rental men on his site; null until the tab is opened.
  final List<RentalWorker>? rental;
  final String? rentalError;

  const SafetyState({
    required this.selected,
    this.step = 1,
    this.forward = true,
    this.mode = 0,
    this.picks = const {},
    this.open = const {},
    this.sending = false,
    this.rental,
    this.rentalError,
  });

  RentalWorker? rentalOf(String code) => code.startsWith(rentalPrefix)
      ? rental?.where((w) => w.id == code.substring(rentalPrefix.length)).firstOrNull
      : null;

  List<String> picksOf(String code) => picks[code] ?? const [];

  bool get allPicked => selected.every((c) => picksOf(c).isNotEmpty);

  bool get canNext => switch (step) {
    1 => selected.isNotEmpty,
    2 => allPicked,
    _ => !sending,
  };

  SafetyState copyWith({
    int? step,
    bool? forward,
    int? mode,
    Set<String>? selected,
    Map<String, List<String>>? picks,
    Map<String, String?>? open,
    bool? sending,
    List<RentalWorker>? rental,
    String? Function()? rentalError,
  }) => SafetyState(
    step: step ?? this.step,
    forward: forward ?? this.forward,
    mode: mode ?? this.mode,
    selected: selected ?? this.selected,
    picks: picks ?? this.picks,
    open: open ?? this.open,
    sending: sending ?? this.sending,
    rental: rental ?? this.rental,
    rentalError: rentalError != null ? rentalError() : this.rentalError,
  );
}
