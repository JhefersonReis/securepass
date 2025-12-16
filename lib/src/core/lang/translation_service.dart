import 'dart:ui';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'en_us.dart';
import 'pt_br.dart';

class TranslationService extends Translations {
  static Locale? get locale {
    final box = GetStorage();
    final localeString = box.read('locale');
    if (localeString != null) {
      final parts = localeString.split('_');
      return Locale(parts[0], parts[1]);
    }
    return Get.deviceLocale;
  }

  static const fallbackLocale = Locale('en', 'US');

  @override
  Map<String, Map<String, String>> get keys => {
    'en_US': enUs,
    'pt_BR': ptBr,
  };
}
