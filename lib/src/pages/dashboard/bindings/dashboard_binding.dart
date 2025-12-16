import 'package:get/get.dart';
import '../../home/bindings/home_binding.dart';
import '../../settings/bindings/settings_binding.dart';
import '../../vault/bindings/vault_binding.dart';
import '../presentation/controllers/dashboard_controller.dart';

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => DashboardController());
    HomeBinding().dependencies();
    VaultBinding().dependencies();
    SettingsBinding().dependencies();
  }
}
