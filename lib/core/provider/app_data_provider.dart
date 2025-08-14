import 'package:flutter/material.dart';

import '../utils/utils.dart';

class AppDataProvider extends ChangeNotifier {
  bool _isDark = false;

  bool get isDark => _isDark;

  AppDataProvider() {
    _isDark = getSavedThemeMode();
    _isOnline = getOnlineStatusMode();
  }

  void toggleTheme() {
    _isDark = !_isDark;
    setThemeMode(_isDark);
    notifyListeners();
  }

  bool getSavedThemeMode() {
    final appDataBox = HiveInstance.getBox(HiveBoxName.appDataBox);
    return appDataBox?.get("isDarkMode", defaultValue: false) ?? false;
  }

  Future<void> setThemeMode(bool isDarkMode) async {
    final appDataBox = HiveInstance.getBox(HiveBoxName.appDataBox);
    await appDataBox?.put("isDarkMode", isDarkMode);
  }

  bool _isOnline = false;

  bool get isOnline => _isOnline;

  void setOnlineStatus() {
    _isOnline = !_isOnline;
    setOnlineStatusMode(_isOnline);
    notifyListeners();
  }

  bool getOnlineStatusMode() {
    final appDataBox = HiveInstance.getBox(HiveBoxName.appDataBox);
    return appDataBox?.get("isOnline", defaultValue: false) ?? false;
  }

  Future<void> setOnlineStatusMode(bool isOnline) async {
    final appDataBox = HiveInstance.getBox(HiveBoxName.appDataBox);
    await appDataBox?.put("isOnline", isOnline);
  }
}
