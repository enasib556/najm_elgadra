import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Keychain / Keystore storage for the session token.
abstract final class SecureCache {
  static const _storage = FlutterSecureStorage(aOptions: AndroidOptions(encryptedSharedPreferences: true));

  static Future<String?> getData({required String key}) async {
    try {
      return await _storage.read(key: key);
    } catch (_) {
      return null;
    }
  }

  static Future<void> setData({required String key, required String value}) => _storage.write(key: key, value: value);

  static Future<void> removeData({required String key}) => _storage.delete(key: key);
}
