import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeSwitchTile extends StatelessWidget {
  final String title;
  final RxBool value;
  final Function(bool) onChanged;

  const HomeSwitchTile({
    super.key,
    required this.title,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
          Obx(
            () => Switch(
              value: value.value,
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }
}
