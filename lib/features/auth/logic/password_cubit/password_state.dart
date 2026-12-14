class PasswordState {
  final bool loading;

  /// Forgot flow: 0 = ask identifier, 1 = code + new password.
  final int step;
  final String? error;
  final String? info;
  final bool done;

  const PasswordState({this.loading = false, this.step = 0, this.error, this.info, this.done = false});
}
