import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppPreferences {
  static const String _keyThemeMode = 'theme_mode';
  static const String _keyQuickYoDefaultWord = 'quick_yo_default_word';
  static const String _keyRequireBiometricsSecure = 'require_biometrics_secure_yo';
  static const String _keyRequireBiometricsCave = 'require_biometrics_cave_yo';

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

  /// Whether biometric authentication (Fingerprint / Face ID) is required for Secure Yo
  bool get requireBiometricsForSecureYo {
    return _prefs.getBool(_keyRequireBiometricsSecure) ?? true;
  }

  Future<bool> setRequireBiometricsForSecureYo(bool value) async {
    return await _prefs.setBool(_keyRequireBiometricsSecure, value);
  }

  /// Whether biometric authentication (Fingerprint / Face ID) is required for Cave Yos
  bool get requireBiometricsForCaveYo {
    return _prefs.getBool(_keyRequireBiometricsCave) ?? true;
  }

  Future<bool> setRequireBiometricsForCaveYo(bool value) async {
    return await _prefs.setBool(_keyRequireBiometricsCave, value);
  }
}
