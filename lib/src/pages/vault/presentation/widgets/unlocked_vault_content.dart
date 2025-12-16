import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/vault_model.dart';
import 'vault_group_tile.dart';

class UnlockedVaultContent extends StatelessWidget {
  final List<PasswordGroup> groups;
  final VoidCallback onLock;
  final VoidCallback onAddGroup;
  final Function(PasswordGroup) onEditGroup;
  final Function(PasswordGroup) onDeleteGroup;
  final Function(String) onAddPassword;
  final Function(PasswordItem) onViewPassword;
  final Function(String, PasswordItem) onEditPassword;
  final Function(String, String) onDeletePassword;

  const UnlockedVaultContent({
    super.key,
    required this.groups,
    required this.onLock,
    required this.onAddGroup,
    required this.onEditGroup,
    required this.onDeleteGroup,
    required this.onAddPassword,
    required this.onViewPassword,
    required this.onEditPassword,
    required this.onDeletePassword,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'vault_title'.tr,
                  style: context.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Row(
                  children: [
                    IconButton(
                      icon: Icon(Icons.lock_outline, color: context.theme.iconTheme.color),
                      onPressed: onLock,
                    ),
                    IconButton(
                      icon: Icon(Icons.create_new_folder_outlined, color: context.theme.iconTheme.color),
                      onPressed: onAddGroup,
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Builder(
                builder: (context) {
                  if (groups.isEmpty) {
                    return Center(
                      child: Text(
                        'vault_empty_state'.tr,
                        textAlign: TextAlign.center,
                        style: TextStyle(color: context.theme.hintColor, fontSize: 16),
                      ),
                    );
                  }
                  return ListView.builder(
                    itemCount: groups.length,
                    itemBuilder: (context, index) {
                      final group = groups[index];
                      return VaultGroupTile(
                        group: group,
                        onEditGroup: onEditGroup,
                        onAddPassword: onAddPassword,
                        onDeleteGroup: onDeleteGroup,
                        onViewPassword: onViewPassword,
                        onEditPassword: onEditPassword,
                        onDeletePassword: onDeletePassword,
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
