import 'package:get/get.dart';
import 'package:secure_pass/src/core/constants/routes_constants.dart';
import 'package:secure_pass/src/pages/dashboard/bindings/dashboard_binding.dart';
import 'package:secure_pass/src/pages/dashboard/presentation/views/dashboard_view.dart';

import 'package:secure_pass/src/pages/vault/bindings/vault_binding.dart';
import 'package:secure_pass/src/pages/vault/presentation/views/vault_view.dart';
import 'package:secure_pass/src/pages/settings/bindings/settings_binding.dart';
import 'package:secure_pass/src/pages/settings/presentation/views/settings_view.dart';

List<GetPage> get appPages => [
  GetPage(
    name: RoutesConstants.home,
    binding: DashboardBinding(),
    page: () => const DashboardView(),
  ),
  GetPage(
    name: RoutesConstants.vault,
    binding: VaultBinding(),
    page: () => const VaultView(),
  ),
  GetPage(
    name: RoutesConstants.settings,
    binding: SettingsBinding(),
    page: () => const SettingsView(),
  ),
];
