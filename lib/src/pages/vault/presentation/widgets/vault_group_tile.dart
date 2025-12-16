import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/vault_model.dart';
import 'vault_password_item.dart';

class VaultGroupTile extends StatelessWidget {
  final PasswordGroup group;
  final Function(PasswordGroup) onEditGroup;
  final Function(String) onAddPassword;
  final Function(PasswordGroup) onDeleteGroup;
  final Function(PasswordItem) onViewPassword;
  final Function(String, PasswordItem) onEditPassword;
  final Function(String, String) onDeletePassword;

  const VaultGroupTile({
    super.key,
    required this.group,
    required this.onEditGroup,
    required this.onAddPassword,
    required this.onDeleteGroup,
    required this.onViewPassword,
    required this.onEditPassword,
    required this.onDeletePassword,
  });

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        initiallyExpanded: false,
        title: Text(
          group.name,
          style: context.textTheme.titleLarge?.copyWith(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconColor: context.theme.iconTheme.color,
        collapsedIconColor: context.theme.iconTheme.color,
        childrenPadding: EdgeInsets.zero,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: Icon(Icons.edit, size: 18, color: context.theme.iconTheme.color),
              onPressed: () => onEditGroup(group),
            ),
            IconButton(
              icon: Icon(Icons.add_circle_outline, size: 18, color: context.theme.iconTheme.color),
              onPressed: () => onAddPassword(group.id),
            ),
            IconButton(
              icon: const Icon(Icons.delete_outline, size: 18, color: Colors.redAccent),
              onPressed: () => onDeleteGroup(group),
            ),
          ],
        ),
        children: group.items
            .map(
              (item) => VaultPasswordItem(
                groupId: group.id,
                item: item,
                onView: () => onViewPassword(item),
                onEdit: () => onEditPassword(group.id, item),
                onDelete: () => onDeletePassword(group.id, item.id),
              ),
            )
            .toList(),
      ),
    );
  }
}
