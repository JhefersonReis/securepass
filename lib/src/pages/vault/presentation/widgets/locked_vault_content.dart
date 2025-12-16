import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LockedVaultContent extends StatelessWidget {
  final bool isLoading;
  final VoidCallback onUnlock;

  const LockedVaultContent({
    super.key,
    required this.isLoading,
    required this.onUnlock,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.fingerprint, size: 80, color: context.theme.colorScheme.primary),
          const SizedBox(height: 20),
          Text(
            'vault_locked_title'.tr,
            style: context.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'vault_locked_subtitle'.tr,
            style: TextStyle(color: context.theme.hintColor, fontSize: 16),
          ),
          const SizedBox(height: 40),
          SizedBox(
            width: 200,
            height: 50,
            child: ElevatedButton(
              onPressed: isLoading ? null : onUnlock,
              style: ElevatedButton.styleFrom(
                backgroundColor: context.theme.colorScheme.primary,
                foregroundColor: context.theme.colorScheme.onPrimary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: isLoading
                  ? const SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(strokeWidth: 2, color: Colors.black),
                    )
                  : Text(
                      'vault_unlock_button'.tr,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
