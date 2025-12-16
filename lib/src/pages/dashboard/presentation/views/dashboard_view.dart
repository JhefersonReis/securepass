import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../home/presentation/views/home_view.dart';
import '../../../settings/presentation/views/settings_view.dart';
import '../../../vault/presentation/views/vault_view.dart';
import '../controllers/dashboard_controller.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      body: PageView(
        controller: controller.pageController,
        physics: const NeverScrollableScrollPhysics(),
        onPageChanged: (index) {
          controller.tabIndex.value = index;
        },
        children: [
          HomeView(),
          VaultView(),
          SettingsView(),
        ],
      ),
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          backgroundColor: context.theme.bottomNavigationBarTheme.backgroundColor,
          selectedItemColor: context.theme.bottomNavigationBarTheme.selectedItemColor,
          unselectedItemColor: context.theme.bottomNavigationBarTheme.unselectedItemColor,
          currentIndex: controller.tabIndex.value,
          type: BottomNavigationBarType.fixed,
          onTap: controller.changeTabIndex,
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_filled),
              label: 'bottom_navigation_generator'.tr,
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.vpn_key),
              label: 'bottom_navigation_vault'.tr,
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: 'bottom_navigation_settings'.tr,
            ),
          ],
        ),
      ),
    );
  }
}
