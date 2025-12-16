import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../../../core/services/theme_service.dart';
import '../../../../core/services/csv_service.dart';
import '../../../../pages/vault/presentation/controllers/vault_controller.dart';

class SettingsController extends GetxController {
  final ThemeService _themeService = Get.find<ThemeService>();
  final _box = GetStorage();
  final _localeKey = 'locale';

  final RxBool isDarkMode = Get.find<ThemeService>().isDarkMode.obs;
  final RxString currentLanguage = ''.obs;

  @override
  void onInit() {
    isDarkMode.value = _themeService.isDarkMode;
    _loadLocale(updateSystem: false);
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
    _loadLocale(updateSystem: true);
  }

  void toggleTheme() {
    _themeService.switchTheme();
    isDarkMode.value = _themeService.isDarkMode;
  }

  void _loadLocale({bool updateSystem = true}) {
    String? localeString = _box.read(_localeKey);
    if (localeString != null) {
      final parts = localeString.split('_');
      final locale = Locale(parts[0], parts[1]);

      if (updateSystem) {
        Get.updateLocale(locale);
      }

      _updateLanguageLabel(locale);
    } else {
      _updateLanguageLabel(Get.locale ?? const Locale('en', 'US'));
    }
  }

  void updateLanguage(Locale locale) {
    Get.updateLocale(locale);
    _box.write(_localeKey, '${locale.languageCode}_${locale.countryCode}');
    _updateLanguageLabel(locale);
  }

  void _updateLanguageLabel(Locale locale) {
    if (locale.languageCode == 'pt') {
      currentLanguage.value = 'Português';
    } else {
      currentLanguage.value = 'English';
    }
  }

  final CsvService _csvService = CsvService();

  Future<void> importCsv() async {
    try {
      final items = await _csvService.pickAndImportCsv();
      if (items.isNotEmpty) {
        if (Get.isRegistered<VaultController>()) {
          final vaultController = Get.find<VaultController>();
          await vaultController.importPasswords('vault_imported_group_name'.tr, items);
          Get.snackbar(
            'general_success'.tr,
            'settings_import_success'.trParams({'count': items.length.toString()}),
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.green,
            colorText: Colors.white,
          );
        } else {
          Get.snackbar(
            'general_error'.tr,
            'settings_import_error'.trParams({'error': 'Vault not ready'}),
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
        }
      }
    } catch (e) {
      Get.snackbar(
        'general_error'.tr,
        'settings_import_error'.trParams({'error': e.toString()}),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<void> exportCsv() async {
    try {
      if (Get.isRegistered<VaultController>()) {
        final vaultController = Get.find<VaultController>();
        final allItems = vaultController.groups.expand((g) => g.items).toList();

        if (allItems.isEmpty) {
          Get.snackbar('general_attention'.tr, 'No passwords to export', snackPosition: SnackPosition.BOTTOM);
          return;
        }

        await _csvService.exportToCsv(allItems);
      } else {
        Get.snackbar(
          'general_error'.tr,
          'settings_import_error'.trParams({'error': 'Vault not ready'}),
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'general_error'.tr,
        'settings_import_error'.trParams({'error': e.toString()}),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }
}
