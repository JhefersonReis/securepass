import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LanguageOptionTile extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const LanguageOptionTile({
    super.key,
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        title,
        style: context.textTheme.bodyLarge?.copyWith(
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          color: isSelected ? context.theme.colorScheme.primary : context.textTheme.bodyLarge?.color,
        ),
      ),
      trailing: isSelected ? Icon(Icons.check, color: context.theme.colorScheme.primary) : null,
      onTap: onTap,
    );
  }
}
