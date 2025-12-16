import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter/services.dart';
import '../../data/models/vault_model.dart';

class VaultPasswordItem extends StatelessWidget {
  final String groupId;
  final PasswordItem item;
  final VoidCallback onView;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const VaultPasswordItem({
    super.key,
    required this.groupId,
    required this.item,
    required this.onView,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.theme.cardTheme.color,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: context.theme.dividerColor),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: context.textTheme.bodyLarge?.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
                const SizedBox(height: 4),
                Text(
                  '••••••••',
                  style: context.textTheme.bodyMedium?.copyWith(
                    fontSize: 20,
                    letterSpacing: 2,
                    height: 1,
                    color: context.theme.hintColor,
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              IconButton(
                icon: Icon(Icons.visibility_outlined, size: 20, color: context.theme.iconTheme.color),
                onPressed: onView,
              ),
              IconButton(
                icon: Icon(Icons.edit_outlined, size: 20, color: context.theme.iconTheme.color),
                onPressed: onEdit,
              ),
              IconButton(
                icon: Icon(Icons.copy_outlined, size: 20, color: context.theme.iconTheme.color),
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: item.password));
                  Get.snackbar(
                    'general_success'.tr,
                    'vault_password_copied'.tr,
                    snackPosition: SnackPosition.BOTTOM,
                    backgroundColor: Colors.white,
                    colorText: Colors.black,
                  );
                },
              ),
              IconButton(
                icon: const Icon(Icons.delete_outline, size: 20, color: Colors.redAccent),
                onPressed: onDelete,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
