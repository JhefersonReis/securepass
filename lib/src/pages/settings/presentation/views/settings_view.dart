import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/settings_controller.dart';
import '../widgets/setting_section_container.dart';
import '../widgets/setting_list_tile.dart';
import '../widgets/language_option_tile.dart';

class SettingsView extends GetView<SettingsController> {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'settings_title'.tr,
                style: context.textTheme.titleLarge?.copyWith(fontSize: 24),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: ListView(
                  children: [
                    // Geral Section
                    SettingSectionContainer(
                      title: 'settings_general_section'.tr,
                      children: [
                        SettingListTile(
                          icon: Icons.dark_mode_outlined,
                          title: 'settings_theme_title'.tr,
                          trailing: Obx(
                            () => Switch(
                              value: controller.isDarkMode.value,
                              onChanged: (val) => controller.toggleTheme(),
                              activeThumbColor: context.theme.switchTheme.thumbColor?.resolve({WidgetState.selected}),
                              activeTrackColor: context.theme.switchTheme.trackColor?.resolve({WidgetState.selected}),
                            ),
                          ),
                        ),
                        SettingListTile(
                          icon: Icons.language,
                          title: 'settings_language_title'.tr,
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Obx(
                                () => Text(
                                  controller.currentLanguage.value,
                                  style: context.textTheme.bodyMedium?.copyWith(
                                    color: context.theme.textTheme.bodyMedium?.color?.withValues(alpha: 0.7),
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Icon(Icons.arrow_forward_ios, size: 14, color: context.theme.iconTheme.color),
                            ],
                          ),
                          onTap: () {
                            _showLanguageBottomSheet(context);
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Import/Export Section
                    SettingSectionContainer(
                      title: 'settings_import_export_section'.tr,
                      children: [
                        SettingListTile(
                          icon: Icons.file_upload_outlined,
                          title: 'settings_import_csv'.tr,
                          trailing: Icon(Icons.arrow_forward_ios, size: 14, color: context.theme.iconTheme.color),
                          onTap: controller.importCsv,
                        ),
                        SettingListTile(
                          icon: Icons.file_download_outlined,
                          title: 'settings_export_csv'.tr,
                          trailing: Icon(Icons.arrow_forward_ios, size: 14, color: context.theme.iconTheme.color),
                          onTap: controller.exportCsv,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showLanguageBottomSheet(BuildContext context) {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: context.theme.cardTheme.color,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'language_selection_title'.tr,
              style: context.textTheme.titleLarge,
            ),
            const SizedBox(height: 20),
            LanguageOptionTile(
              title: 'language_en_US'.tr,
              isSelected: Get.locale?.languageCode == 'en',
              onTap: () {
                controller.updateLanguage(const Locale('en', 'US'));
                Get.back();
              },
            ),
            LanguageOptionTile(
              title: 'language_pt_BR'.tr,
              isSelected: Get.locale?.languageCode == 'pt',
              onTap: () {
                controller.updateLanguage(const Locale('pt', 'BR'));
                Get.back();
              },
            ),
          ],
        ),
      ),
    );
  }
}
