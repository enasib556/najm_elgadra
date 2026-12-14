import 'package:shared_preferences/shared_preferences.dart';

/// Simple settings (language, theme).
abstract final class CacheHelper {
  static SharedPreferences? _prefs;

  static Future<void> init() async => _prefs = await SharedPreferences.getInstance();

  static String? getString(String key) => _prefs?.getString(key);

  static Future<void> setString(String key, String value) async => _prefs?.setString(key, value);
}
