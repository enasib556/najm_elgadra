import 'package:hr/features/team/data/model/employee.dart';

class TeamState {
  final bool loading;
  final String? error;

  /// Everyone on his sites (`me/team`, scope `site`).
  final List<Employee> server;

  /// The whole company (`me/team?scope=all`).
  final List<Employee> all;

  /// His own "with me" pick (codes); null = the server team.
  final Set<String>? picked;
  final bool dirty;

  const TeamState({
    this.loading = false,
    this.error,
    this.server = const [],
    this.all = const [],
    this.picked,
    this.dirty = false,
  });

  bool get empty => server.isEmpty && all.isEmpty;

  Set<String> get myCodes => picked ?? {for (final e in server) e.code};

  List<Employee> get everyone => {
    for (final e in [...server, ...all]) e.code: e,
  }.values.toList();

  /// "With me": the picked people, server team when nothing was picked.
  List<Employee> get mine => everyone.where((e) => myCodes.contains(e.code)).toList();

  Employee? byCode(String code) => everyone.where((e) => e.code == code).firstOrNull;

  TeamState copyWith({bool? loading, String? Function()? error, Set<String>? picked, bool? dirty}) => TeamState(
    loading: loading ?? this.loading,
    error: error != null ? error() : this.error,
    server: server,
    all: all,
    picked: picked ?? this.picked,
    dirty: dirty ?? this.dirty,
  );
}
