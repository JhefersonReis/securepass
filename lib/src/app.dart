import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:secure_pass/src/core/constants/routes_constants.dart';
import 'package:secure_pass/src/app_pages.dart';
import 'package:secure_pass/src/core/lang/translation_service.dart';
import 'package:secure_pass/src/core/services/theme_service.dart';
import 'package:secure_pass/src/core/theme/app_theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Secure Pass',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: Get.find<ThemeService>().themeMode,
      initialRoute: RoutesConstants.home,
      getPages: appPages,
      locale: TranslationService.locale,
      fallbackLocale: TranslationService.fallbackLocale,
      translations: TranslationService(),
    );
  }
}
