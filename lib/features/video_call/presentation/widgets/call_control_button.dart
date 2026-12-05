import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';

class CallControlButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onPressed;
  final bool active;
  final bool danger;

  const CallControlButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
    this.active = true,
    this.danger = false,
  });

  @override
  Widget build(BuildContext context) {
    final size = danger ? 68.0 : 56.0;
    final background = danger
        ? AppColors.error
        : active
            ? Colors.white.withValues(alpha: 0.14)
            : Colors.white;
    final iconColor = !danger && !active ? AppColors.textPrimary : Colors.white;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Tooltip(
          message: label,
          child: Material(
            color: background,
            shape: const CircleBorder(),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: onPressed,
              child: SizedBox(
                width: size,
                height: size,
                child: Icon(icon, size: danger ? 28 : 24, color: iconColor),
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSizes.sm),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.white.withValues(alpha: 0.8),
              ),
        ),
      ],
    );
  }
}
