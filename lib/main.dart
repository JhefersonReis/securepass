import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:secure_pass/src/core/services/theme_service.dart';
import 'src/app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Get.putAsync(() => ThemeService().init());
  runApp(const MyApp());
}
