import 'package:hr/features/rental/data/model/rental_worker.dart';

class RentalState {
  final List<RentalWorker> workers;
  final bool loading;
  final String? error;
  final String? projectId;

  /// Name of [projectId], to tell "another site" from this one.
  final String? siteName;

  /// The month shown in the calendar; [start] / [end] are its days.
  final DateTime month;
  final int start;
  final int end;

  /// True after the first tap in the calendar (waiting for the end day).
  final bool picking;

  /// A day was tapped since the calendar opened (drives the hint text).
  final bool touched;
  final bool sending;

  const RentalState({
    required this.month,
    required this.start,
    required this.end,
    this.workers = const [],
    this.loading = false,
    this.error,
    this.projectId,
    this.siteName,
    this.picking = false,
    this.touched = false,
    this.sending = false,
  });

  int get days => end - start + 1;

  /// The server's duplicate day, only when it is inside the chosen range
  /// and on a different site (an old day elsewhere must not lock him).
  String? dupIn(RentalWorker w) {
    final d = w.dupDay;
    if (d == null) return w.dupDate == null ? null : (w.dupSite != null && w.dupSite == siteName ? null : w.dupDate);
    if (w.dupSite != null && w.dupSite == siteName) return null;
    return d.isBefore(day(start)) || d.isAfter(day(end)) ? null : w.dupDate;
  }

  /// Cannot go on the sheet: appointment unsigned, or claimed elsewhere.
  bool locked(RentalWorker w) => w.pending || dupIn(w) != null;

  int get presentCount => workers.where((w) => w.present && !locked(w)).length;

  bool get canSend => projectId != null && presentCount > 0 && !sending;

  DateTime day(int d) => DateTime(month.year, month.month, d);

  RentalState copyWith({
    List<RentalWorker>? workers,
    bool? loading,
    String? Function()? error,
    String? projectId,
    String? siteName,
    int? start,
    int? end,
    bool? picking,
    bool? touched,
    bool? sending,
  }) => RentalState(
    month: month,
    workers: workers ?? this.workers,
    loading: loading ?? this.loading,
    error: error != null ? error() : this.error,
    projectId: projectId ?? this.projectId,
    siteName: siteName ?? this.siteName,
    start: start ?? this.start,
    end: end ?? this.end,
    picking: picking ?? this.picking,
    touched: touched ?? this.touched,
    sending: sending ?? this.sending,
  );
}
