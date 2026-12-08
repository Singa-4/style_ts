import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:style_ts/theme_prefs.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() => FlutterSecureStorage.setMockInitialValues(<String, String>{}));

  test('missing or unknown theme defaults to dark', () async {
    expect(await ThemePrefs.loadThemeMode(), isTrue);
    await const FlutterSecureStorage().write(
      key: 'app_theme_mode',
      value: 'unknown',
    );
    expect(await ThemePrefs.loadThemeMode(), isTrue);
  });

  test('light mode is stored using the required key and value', () async {
    await ThemePrefs.saveThemeMode(false);
    expect(
      await const FlutterSecureStorage().read(key: 'app_theme_mode'),
      'light',
    );
    expect(await ThemePrefs.loadThemeMode(), isFalse);
  });

  test('dark mode replaces a previously stored light mode', () async {
    await ThemePrefs.saveThemeMode(false);
    await ThemePrefs.saveThemeMode(true);
    expect(
      await const FlutterSecureStorage().read(key: 'app_theme_mode'),
      'dark',
    );
    expect(await ThemePrefs.loadThemeMode(), isTrue);
  });
}
