import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:yo_stack/core/services/app_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('AppPreferences Tests', () {
    test('default values', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await AppPreferences.init();

      expect(prefs.themeMode, ThemeMode.system);
      expect(prefs.quickYoDefaultWord, 'Yo');
    });

    test('themeMode persistence', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await AppPreferences.init();

      await prefs.setThemeMode(ThemeMode.dark);
      expect(prefs.themeMode, ThemeMode.dark);

      await prefs.setThemeMode(ThemeMode.light);
      expect(prefs.themeMode, ThemeMode.light);
    });

    test('quickYoDefaultWord persistence', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await AppPreferences.init();

      await prefs.setQuickYoDefaultWord('Hello');
      expect(prefs.quickYoDefaultWord, 'Hello');
    });
  });
}
