import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';
import '../../../vault/data/models/vault_model.dart';
import '../../../vault/presentation/controllers/vault_controller.dart';
import '../../data/models/generated_password_history.dart';

class HomeController extends GetxController {
  final RxString generatedPassword = ''.obs;
  final RxDouble passwordLength = 12.0.obs;
  final RxBool includeUppercase = true.obs;
  final RxBool includeLowercase = true.obs;
  final RxBool includeNumbers = true.obs;
  final RxBool includeSymbols = false.obs;

  final RxDouble passwordStrength = 0.0.obs;

  Color get strengthColor {
    if (passwordStrength.value < 0.3) return Colors.redAccent;
    if (passwordStrength.value < 0.6) return Colors.orangeAccent;
    if (passwordStrength.value < 0.8) return Colors.yellow;
    return const Color(0xFF75E685); // Green
  }

  final RxList<GeneratedPasswordHistory> passwordHistory = <GeneratedPasswordHistory>[].obs;

  @override
  void onInit() {
    super.onInit();
    generatePassword();
  }

  void generatePassword() {
    final random = Random.secure();

    String lower = 'abcdefghijklmnopqrstuvwxyz';
    String upper = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
    String numbers = '0123456789';
    String symbols = '!@#\$%^&*()-_=+[]{}|;:,.<>?';

    String allChars = '';
    List<String> mandatoryChars = [];

    if (includeLowercase.value) {
      allChars += lower;
      mandatoryChars.add(lower[random.nextInt(lower.length)]);
    }
    if (includeUppercase.value) {
      allChars += upper;
      mandatoryChars.add(upper[random.nextInt(upper.length)]);
    }
    if (includeNumbers.value) {
      allChars += numbers;
      mandatoryChars.add(numbers[random.nextInt(numbers.length)]);
    }
    if (includeSymbols.value) {
      allChars += symbols;
      mandatoryChars.add(symbols[random.nextInt(symbols.length)]);
    }

    if (allChars.isEmpty) {
      generatedPassword.value = '';
      return;
    }

    final remainingLength = passwordLength.value.toInt() - mandatoryChars.length;

    List<String> passwordList = [...mandatoryChars];

    for (int i = 0; i < remainingLength; i++) {
      passwordList.add(allChars[random.nextInt(allChars.length)]);
    }

    passwordList.shuffle(random);

    final finalPassword = passwordList.join();

    generatedPassword.value = finalPassword;
    _calculateStrength(finalPassword);

    addToHistory(finalPassword);
  }

  void _calculateStrength(String password) {
    if (password.isEmpty) {
      passwordStrength.value = 0.0;
      return;
    }

    double strength = 0.0;

    double lengthScore = password.length / 20.0;
    if (lengthScore > 0.4) lengthScore = 0.4;
    strength += lengthScore;

    bool hasUpper = password.contains(RegExp(r'[A-Z]'));
    bool hasLower = password.contains(RegExp(r'[a-z]'));
    bool hasDigits = password.contains(RegExp(r'[0-9]'));
    bool hasSpecial = password.contains(RegExp(r'[!@#\$%^&*(),.?":{}|<>]'));

    if (hasUpper) strength += 0.15;
    if (hasLower) strength += 0.15;
    if (hasDigits) strength += 0.15;
    if (hasSpecial) strength += 0.15;

    if (password.length < 8) {
      strength *= 0.5;
    }

    if (hasUpper && hasLower && hasDigits && hasSpecial && password.length >= 12) {
      strength += 0.1;
    }

    passwordStrength.value = strength.clamp(0.05, 1.0);
  }

  void addToHistory(String password) {
    passwordHistory.insert(0, GeneratedPasswordHistory(password: password, createdAt: DateTime.now()));
    if (passwordHistory.length > 20) {
      passwordHistory.removeLast();
    }
  }

  void copyToClipboard([String? password]) {
    Clipboard.setData(ClipboardData(text: password ?? generatedPassword.value));
    Get.snackbar(
      'general_success'.tr,
      'home_password_copied_to_clipboard'.tr,
      snackPosition: SnackPosition.TOP,
      backgroundColor: Get.theme.cardTheme.color,
      colorText: Get.theme.textTheme.bodyLarge?.color,
      margin: const EdgeInsets.all(10),
      duration: const Duration(seconds: 2),
    );
  }

  void saveToVault([String? password]) {
    final passwordToSave = password ?? generatedPassword.value;
    try {
      final VaultController vaultController = Get.find<VaultController>();

      if (vaultController.groups.isEmpty) {
        Get.snackbar(
          'general_attention'.tr,
          'home_create_group_first'.tr,
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.amber,
          colorText: Colors.black,
        );
        return;
      }

      final nameController = TextEditingController();
      final usernameController = TextEditingController();
      final passwordController = TextEditingController(text: passwordToSave);
      RxString selectedGroupId = vaultController.groups.first.id.obs;

      Get.dialog(
        AlertDialog(
          backgroundColor: Get.theme.dialogTheme.backgroundColor,
          title: Text('home_save_to_vault_title'.tr, style: Get.textTheme.titleLarge),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Obx(
                  () => DropdownButtonFormField<String>(
                    initialValue: selectedGroupId.value,
                    dropdownColor: Get.theme.cardTheme.color,
                    style: Get.textTheme.bodyMedium,
                    decoration: InputDecoration(
                      labelText: 'home_group_label'.tr,
                      labelStyle: TextStyle(color: Get.theme.hintColor),
                      enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Get.theme.dividerColor)),
                    ),
                    items: vaultController.groups.map((group) {
                      return DropdownMenuItem(
                        value: group.id,
                        child: Text(group.name),
                      );
                    }).toList(),
                    onChanged: (val) {
                      if (val != null) selectedGroupId.value = val;
                    },
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: nameController,
                  style: Get.textTheme.bodyMedium,
                  decoration: InputDecoration(
                    labelText: 'home_name_label'.tr,
                    labelStyle: TextStyle(color: Get.theme.hintColor),
                    enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Get.theme.dividerColor)),
                  ),
                ),
                TextField(
                  controller: usernameController,
                  style: Get.textTheme.bodyMedium,
                  decoration: InputDecoration(
                    labelText: 'home_username_label'.tr,
                    labelStyle: TextStyle(color: Get.theme.hintColor),
                    enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Get.theme.dividerColor)),
                  ),
                ),
                TextField(
                  controller: passwordController,
                  style: Get.textTheme.bodyMedium,
                  decoration: InputDecoration(
                    labelText: 'home_password_label'.tr,
                    labelStyle: TextStyle(color: Get.theme.hintColor),
                    enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Get.theme.dividerColor)),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Get.back(),
              child: Text('general_cancel'.tr, style: TextStyle(color: Get.theme.hintColor)),
            ),
            TextButton(
              onPressed: () {
                if (nameController.text.isNotEmpty && passwordController.text.isNotEmpty) {
                  vaultController.addPassword(
                    selectedGroupId.value,
                    PasswordItem(
                      id: const Uuid().v4(),
                      name: nameController.text,
                      password: passwordController.text,
                      username: usernameController.text,
                    ),
                  );
                  Get.back();
                  Get.snackbar(
                    'general_success'.tr,
                    'home_password_saved_success'.tr,
                    snackPosition: SnackPosition.TOP,
                    backgroundColor: Get.theme.colorScheme.primary,
                    colorText: Get.theme.colorScheme.onPrimary,
                  );
                } else {
                  Get.snackbar(
                    'general_error'.tr,
                    'home_name_password_required'.tr,
                    snackPosition: SnackPosition.TOP,
                    backgroundColor: Colors.redAccent,
                    colorText: Colors.white,
                  );
                }
              },
              child: Text('general_save'.tr, style: TextStyle(color: Get.theme.colorScheme.primary)),
            ),
          ],
        ),
      );
    } catch (e) {
      Get.snackbar(
        'general_error'.tr,
        'home_error_accessing_vault'.trParams({'error': e.toString()}),
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
    }
  }
}
