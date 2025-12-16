import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/home_controller.dart';
import '../widgets/home_switch_tile.dart';

class HomeView extends GetView<HomeController> {
  HomeView({super.key});

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      endDrawer: Drawer(
        backgroundColor: context.theme.drawerTheme.backgroundColor,
        child: Column(
          children: [
            const SizedBox(height: 50), // Drawer header spacing
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Text(
                'home_history_title'.tr,
                style: context.textTheme.titleLarge?.copyWith(fontSize: 20),
              ),
            ),
            Divider(color: context.theme.dividerColor),
            Expanded(
              child: Obx(() {
                if (controller.passwordHistory.isEmpty) {
                  return Center(
                    child: Text(
                      'home_no_password_generated'.tr,
                      style: TextStyle(color: context.theme.hintColor),
                    ),
                  );
                }
                return ListView.separated(
                  itemCount: controller.passwordHistory.length,
                  separatorBuilder: (_, __) => Divider(color: context.theme.dividerColor),
                  itemBuilder: (context, index) {
                    final item = controller.passwordHistory[index];
                    final duration = DateTime.now().difference(item.createdAt);
                    String timeAgo;
                    if (duration.inMinutes < 1) {
                      timeAgo = 'home_just_now'.tr;
                    } else if (duration.inMinutes < 60) {
                      timeAgo = 'home_minutes_ago'.trParams({'minutes': duration.inMinutes.toString()});
                    } else if (duration.inHours < 24) {
                      timeAgo = 'home_hours_ago'.trParams({'hours': duration.inHours.toString()});
                    } else {
                      timeAgo = 'home_days_ago'.trParams({'days': duration.inDays.toString()});
                    }

                    return ListTile(
                      title: Text(
                        item.password,
                        style: context.textTheme.bodyLarge?.copyWith(
                          fontFamily: 'monospace',
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(
                        timeAgo,
                        style: TextStyle(color: context.theme.hintColor, fontSize: 12),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: Icon(Icons.copy, size: 20, color: context.theme.iconTheme.color),
                            onPressed: () => controller.copyToClipboard(item.password),
                          ),
                          IconButton(
                            icon: Icon(Icons.bookmark_border, size: 20, color: context.theme.iconTheme.color),
                            onPressed: () => controller.saveToVault(item.password),
                          ),
                        ],
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
      backgroundColor: context.theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'home_generate_password_title'.tr,
                    style: context.textTheme.titleLarge?.copyWith(fontSize: 24),
                  ),
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => _scaffoldKey.currentState?.openEndDrawer(),
                        icon: Icon(Icons.history, color: context.theme.iconTheme.color),
                      ),
                      IconButton(
                        onPressed: () => controller.generatePassword(),
                        icon: Icon(Icons.refresh, color: context.theme.iconTheme.color),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Password Display Card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: context.theme.cardTheme.color,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: context.theme.dividerColor),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Obx(
                            () => FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.centerLeft,
                              child: Text(
                                controller.generatedPassword.value,
                                style: context.textTheme.bodyLarge?.copyWith(
                                  fontSize: 22,
                                  fontFamily: 'monospace',
                                  letterSpacing: 1.5,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Row(
                          children: [
                            IconButton(
                              onPressed: () => controller.saveToVault(),
                              icon: Icon(Icons.bookmark_border, color: context.theme.iconTheme.color),
                            ),
                            IconButton(
                              onPressed: () => controller.copyToClipboard(),
                              icon: Icon(Icons.copy, color: context.theme.iconTheme.color),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    // Strength Bar
                    // Strength Bar
                    Obx(
                      () => Container(
                        height: 8,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: context.theme.highlightColor.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: FractionallySizedBox(
                          alignment: Alignment.centerLeft,
                          widthFactor: controller.passwordStrength.value,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            decoration: BoxDecoration(
                              color: controller.strengthColor,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 25),

              // Length Slider
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'home_length_label'.tr,
                    style: context.textTheme.titleMedium?.copyWith(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Obx(
                    () => Text(
                      controller.passwordLength.value.toInt().toString(),
                      style: context.textTheme.titleLarge?.copyWith(
                        color: context.theme.colorScheme.primary,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ],
              ),
              Obx(
                () => Slider(
                  value: controller.passwordLength.value,
                  min: 4,
                  max: 32,
                  divisions: 28,
                  onChanged: (val) {
                    controller.passwordLength.value = val;
                    controller.generatePassword();
                  },
                ),
              ),

              // Toggles
              HomeSwitchTile(
                title: 'home_include_uppercase'.tr,
                value: controller.includeUppercase,
                onChanged: (val) {
                  controller.includeUppercase.value = val;
                  controller.generatePassword();
                },
              ),
              HomeSwitchTile(
                title: 'home_include_lowercase'.tr,
                value: controller.includeLowercase,
                onChanged: (val) {
                  controller.includeLowercase.value = val;
                  controller.generatePassword();
                },
              ),
              HomeSwitchTile(
                title: 'home_include_numbers'.tr,
                value: controller.includeNumbers,
                onChanged: (val) {
                  controller.includeNumbers.value = val;
                  controller.generatePassword();
                },
              ),
              HomeSwitchTile(
                title: 'home_include_symbols'.tr,
                value: controller.includeSymbols,
                onChanged: (val) {
                  controller.includeSymbols.value = val;
                  controller.generatePassword();
                },
              ),

              const Spacer(),

              // Generate Button
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () => controller.generatePassword(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF75E685),
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    'home_generate_button'.tr,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
