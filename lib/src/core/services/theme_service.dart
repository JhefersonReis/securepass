import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ThemeService extends GetxService {
  late GetStorage _box;
  final _key = 'isDarkMode';

  Future<ThemeService> init() async {
    await GetStorage.init();
    _box = GetStorage();
    return this;
  }

  ThemeMode get themeMode => _loadThemeFromBox() ? ThemeMode.dark : ThemeMode.light;

  bool _loadThemeFromBox() => _box.read(_key) ?? true;

  void saveTheme(bool isDarkMode) => _box.write(_key, isDarkMode);

  void switchTheme() {
    Get.changeThemeMode(_loadThemeFromBox() ? ThemeMode.light : ThemeMode.dark);
    saveTheme(!_loadThemeFromBox());
  }

  bool get isDarkMode => _loadThemeFromBox();
}
