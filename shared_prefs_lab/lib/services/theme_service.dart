import 'package:flutter/material.dart';
import 'prefs_service.dart';

class ThemeService extends ChangeNotifier {
  static final PrefsService _prefs = PrefsService();
  ThemeMode _currentTheme = ThemeMode.system;

  ThemeMode get currentTheme => _currentTheme;

  ThemeService() {
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final themeModeStr = await _prefs.getString('themeMode');
    final useSystem = await _prefs.getBool('useSystemTheme') ?? true;

    if (themeModeStr != null) {
      switch (themeModeStr) {
        case 'light':
          _currentTheme = ThemeMode.light;
          break;
        case 'dark':
          _currentTheme = ThemeMode.dark;
          break;
        default:
          _currentTheme = useSystem ? ThemeMode.system : ThemeMode.light;
      }
      notifyListeners();
    }
  }

  Future<void> setThemeMode(String mode) async {
    await _prefs.setString('themeMode', mode);
    switch (mode) {
      case 'light':
        _currentTheme = ThemeMode.light;
        break;
      case 'dark':
        _currentTheme = ThemeMode.dark;
        break;
      default:
        _currentTheme = ThemeMode.system;
    }
    notifyListeners();
  }

  Future<void> setUseSystemTheme(bool useSystem) async {
    await _prefs.setBool('useSystemTheme', useSystem);
    notifyListeners();
  }
}
