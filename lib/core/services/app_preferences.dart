import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppPreferences {
  static const String _keyThemeMode = 'theme_mode';
  static const String _keyQuickYoDefaultWord = 'quick_yo_default_word';

  final SharedPreferences _prefs;

  AppPreferences._(this._prefs);

  static Future<AppPreferences> init() async {
    final prefs = await SharedPreferences.getInstance();
    return AppPreferences._(prefs);
  }

  /// Theme mode configuration (system, light, dark)
  ThemeMode get themeMode {
    final modeStr = _prefs.getString(_keyThemeMode);
    if (modeStr == null) return ThemeMode.system;
    return ThemeMode.values.firstWhere(
      (e) => e.name == modeStr,
      orElse: () => ThemeMode.system,
    );
  }

  Future<bool> setThemeMode(ThemeMode mode) async {
    return await _prefs.setString(_keyThemeMode, mode.name);
  }

  /// Default word for Quick Yo feature (defaults to "Yo")
  String get quickYoDefaultWord {
    return _prefs.getString(_keyQuickYoDefaultWord) ?? 'Yo';
  }

  Future<bool> setQuickYoDefaultWord(String word) async {
    return await _prefs.setString(_keyQuickYoDefaultWord, word);
  }
}
