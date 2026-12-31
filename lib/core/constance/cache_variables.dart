/// In-memory values filled at startup.
abstract class VariablesCache {
  static String? token;
  static String? languageCode;
}

/// Storage keys — no hard-coded strings elsewhere.
abstract class StorageKeys {
  static const String token = 'token';
  static const String profile = 'profile';
  static const String languageCode = 'languageCode';
  static const String themeMode = 'themeMode';
}
