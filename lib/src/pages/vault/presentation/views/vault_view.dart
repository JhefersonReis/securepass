import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:uuid/uuid.dart';
import '../../data/models/vault_model.dart';
import '../controllers/vault_controller.dart';
import '../widgets/locked_vault_content.dart';
import '../widgets/unlocked_vault_content.dart';

class VaultView extends GetView<VaultController> {
  const VaultView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      body: Obx(() {
        if (controller.isLocked.value) {
          return LockedVaultContent(
            isLoading: controller.isLoading.value,
            onUnlock: controller.unlockVault,
          );
        }
        return UnlockedVaultContent(
          groups: controller.groups,
          onLock: () => controller.isLocked.value = true,
          onAddGroup: () => _showGroupDialog(context),
          onEditGroup: (group) => _showGroupDialog(context, group: group),
          onDeleteGroup: (group) => _confirmDeleteGroup(context, group),
          onAddPassword: (groupId) => _showAddPasswordDialog(context, groupId),
          onViewPassword: (item) => _showPasswordDetails(context, item),
          onEditPassword: (groupId, item) => _showAddPasswordDialog(context, groupId, item: item),
          onDeletePassword: (groupId, itemId) => controller.deletePassword(groupId, itemId),
        );
      }),
    );
  }

  void _showGroupDialog(BuildContext context, {PasswordGroup? group}) {
    final TextEditingController nameController = TextEditingController(text: group?.name ?? '');
    Get.dialog(
      AlertDialog(
        backgroundColor: context.theme.dialogTheme.backgroundColor,
        title: Text(
          group == null ? 'vault_new_group_title'.tr : 'vault_edit_group_title'.tr,
          style: context.textTheme.titleLarge,
        ),
        content: TextField(
          controller: nameController,
          style: context.textTheme.bodyMedium,
          decoration: InputDecoration(
            hintText: 'vault_new_group_hint'.tr,
            hintStyle: TextStyle(color: context.theme.hintColor),
            enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: context.theme.dividerColor)),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text('general_cancel'.tr, style: TextStyle(color: context.theme.hintColor)),
          ),
          TextButton(
            onPressed: () {
              if (nameController.text.isNotEmpty) {
                if (group == null) {
                  controller.addGroup(nameController.text);
                } else {
                  controller.updateGroup(group.id, nameController.text);
                }
                Get.back();
              }
            },
            child: Text(
              group == null ? 'vault_create_button'.tr : 'general_save'.tr,
              style: TextStyle(color: context.theme.colorScheme.primary),
            ),
          ),
        ],
      ),
    );
  }

  void _showAddPasswordDialog(BuildContext context, String groupId, {PasswordItem? item}) {
    final nameController = TextEditingController(text: item?.name ?? '');
    final passwordController = TextEditingController(text: item?.password ?? '');
    final usernameController = TextEditingController(text: item?.username ?? '');
    RxString selectedGroupId = groupId.obs;

    Get.dialog(
      AlertDialog(
        backgroundColor: context.theme.dialogTheme.backgroundColor,
        title: Text(
          item == null ? 'vault_new_password_title'.tr : 'vault_edit_password_title'.tr,
          style: context.textTheme.titleLarge,
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Group Selection Dropdown
              Obx(
                () => DropdownButtonFormField<String>(
                  initialValue: selectedGroupId.value,
                  dropdownColor: context.theme.cardTheme.color,
                  style: context.textTheme.bodyMedium,
                  decoration: InputDecoration(
                    labelText: 'home_group_label'.tr,
                    labelStyle: TextStyle(color: context.theme.hintColor),
                    enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: context.theme.dividerColor)),
                  ),
                  items: controller.groups.map((group) {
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
                style: context.textTheme.bodyMedium,
                decoration: InputDecoration(
                  labelText: 'vault_name_label'.tr,
                  labelStyle: TextStyle(color: context.theme.hintColor),
                  enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: context.theme.dividerColor)),
                ),
              ),
              TextField(
                controller: usernameController,
                style: context.textTheme.bodyMedium,
                decoration: InputDecoration(
                  labelText: 'vault_username_label'.tr,
                  labelStyle: TextStyle(color: context.theme.hintColor),
                  enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: context.theme.dividerColor)),
                ),
              ),
              TextField(
                controller: passwordController,
                style: context.textTheme.bodyMedium,
                decoration: InputDecoration(
                  labelText: 'vault_password_label'.tr,
                  labelStyle: TextStyle(color: context.theme.hintColor),
                  enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: context.theme.dividerColor)),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text('general_cancel'.tr, style: TextStyle(color: context.theme.hintColor)),
          ),
          TextButton(
            onPressed: () {
              if (nameController.text.isNotEmpty && passwordController.text.isNotEmpty) {
                if (item == null) {
                  controller.addPassword(
                    selectedGroupId.value,
                    PasswordItem(
                      id: const Uuid().v4(),
                      name: nameController.text,
                      password: passwordController.text,
                      username: usernameController.text,
                    ),
                  );
                } else {
                  item.name = nameController.text;
                  item.password = passwordController.text;
                  item.username = usernameController.text;
                  // Use updatePassword with possibly new group ID
                  controller.updatePassword(groupId, item, newGroupId: selectedGroupId.value);
                }
                Get.back();
              }
            },
            child: Text('general_save'.tr, style: TextStyle(color: context.theme.colorScheme.primary)),
          ),
        ],
      ),
    );
  }

  void _showPasswordDetails(BuildContext context, PasswordItem item) {
    Get.dialog(
      AlertDialog(
        backgroundColor: context.theme.dialogTheme.backgroundColor,
        title: Text(item.name, style: context.textTheme.titleLarge),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (item.username != null && item.username!.isNotEmpty) ...[
              Text('vault_username_display'.tr, style: TextStyle(color: context.theme.hintColor, fontSize: 12)),
              Text(item.username!, style: context.textTheme.bodyLarge),
              const SizedBox(height: 10),
            ],
            Text('vault_password_display'.tr, style: TextStyle(color: context.theme.hintColor, fontSize: 12)),
            SelectableText(
              item.password,
              style: context.textTheme.titleLarge?.copyWith(
                color: context.theme.colorScheme.primary,
                fontSize: 18,
                fontFamily: 'monospace',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text('vault_close_button'.tr, style: TextStyle(color: context.textTheme.bodyMedium?.color)),
          ),
        ],
      ),
    );
  }

  void _confirmDeleteGroup(BuildContext context, PasswordGroup group) {
    Get.dialog(
      AlertDialog(
        backgroundColor: context.theme.dialogTheme.backgroundColor,
        title: Text('vault_delete_group_title'.tr, style: context.textTheme.titleLarge),
        content: Text(
          'vault_delete_group_confirmation'.trParams({'group': group.name}),
          style: context.textTheme.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text('general_cancel'.tr, style: TextStyle(color: context.theme.hintColor)),
          ),
          TextButton(
            onPressed: () {
              controller.deleteGroup(group.id);
              Get.back();
            },
            child: Text('vault_delete_button'.tr, style: const TextStyle(color: Colors.redAccent)),
          ),
        ],
      ),
    );
  }
}
