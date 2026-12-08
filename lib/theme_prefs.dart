import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Device-local theme preference, encrypted by the secure storage plugin.
/// On Android the encryption key is protected by Android Keystore.
class ThemePrefs {
  static const _storage = FlutterSecureStorage();
  static const _key = 'app_theme_mode';

  /// True means dark mode. Keep the original dark theme for a first launch.
  static Future<bool> loadThemeMode() async {
    final value = await _storage.read(key: _key);
    return value != 'light';
  }

  static Future<void> saveThemeMode(bool isDarkMode) =>
      _storage.write(key: _key, value: isDarkMode ? 'dark' : 'light');
}
