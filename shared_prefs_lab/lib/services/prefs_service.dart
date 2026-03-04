import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/settings_model.dart';

class PrefsService {
  static const String _settingsKey = 'app_settings';
  static const String _appLaunchKey = 'app_launch_count';
  static const String _firstInstallKey = 'first_install_date';

  // Singleton Pattern
  static final PrefsService _instance = PrefsService._internal();
  factory PrefsService() => _instance;
  PrefsService._internal();

  // Save Settings
  Future<void> saveSettings(SettingsModel settings) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_settingsKey, settings.toJson().toString());
  }

  // Load Settings
  Future<SettingsModel> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final launchCount = prefs.getInt(_appLaunchKey) ?? 0;

    // ถ้ายังไม่มีข้อมูล สร้าง default settings
    if (!prefs.containsKey(_settingsKey)) {
      final now = DateTime.now();
      final defaultSettings = SettingsModel(firstInstallDate: now);
      await saveSettings(defaultSettings);
      await _incrementLaunchCount(prefs);
      return defaultSettings;
    }

    final settingsJson = prefs.getString(_settingsKey);
    final settings = SettingsModel.fromJson(
      settingsJson != null
          ? Map<String, dynamic>.from(jsonDecode(settingsJson))
          : {},
    );

    // Update launch count
    await _incrementLaunchCount(prefs);
    return settings;
  }

  // Individual Getters/Setters
  Future<void> setString(String key, String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, value);
  }

  Future<String?> getString(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(key);
  }

  Future<void> setInt(String key, int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(key, value);
  }

  Future<int?> getInt(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(key);
  }

  Future<void> setBool(String key, bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(key, value);
  }

  Future<bool?> getBool(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(key);
  }

  Future<void> setDouble(String key, double value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(key, value);
  }

  Future<double?> getDouble(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getDouble(key);
  }

  Future<void> setStringList(String key, List<String> value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(key, value);
  }

  Future<List<String>?> getStringList(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(key);
  }

  // Remove/Clear
  Future<void> remove(String key) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(key);
  }

  Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }

  // Contains Key
  Future<bool> containsKey(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey(key);
  }

  // Get All Keys
  Future<Set<String>> getKeys() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getKeys();
  }

  Future<void> _incrementLaunchCount(SharedPreferences prefs) async {
    final count = prefs.getInt(_appLaunchKey) ?? 0;
    await prefs.setInt(_appLaunchKey, count + 1);
  }
}
