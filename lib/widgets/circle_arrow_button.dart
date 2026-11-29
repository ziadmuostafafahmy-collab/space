import 'package:flutter/material.dart';
import '../core/app_colors.dart';

class CircleArrowButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const CircleArrowButton({
    super.key,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.red,
        foregroundColor: AppColors.white,
        elevation: 0,
        padding: const EdgeInsets.all(12),
        shape: const CircleBorder(),
        minimumSize: Size.zero,
      ),
      child: Icon(icon, size: 22),
    );
  }
}