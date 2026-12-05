import 'package:flutter/material.dart';

import '../constants/app_size.dart';
import 'custom_button.dart';

Future<bool> showConfirmDialog(
  BuildContext context, {
  required String title,
  required String message,
  required String confirmText,
  String cancelText = 'تراجع',
  bool destructive = false,
}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (dialogContext) {
      final textTheme = Theme.of(dialogContext).textTheme;
      return Dialog(
        insetPadding: const EdgeInsets.all(AppSizes.authPadding),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusSheet),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.xxl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(title, style: textTheme.headlineMedium?.copyWith(fontSize: 22)),
              const SizedBox(height: AppSizes.sm),
              Text(
                message,
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium?.copyWith(fontSize: 15),
              ),
              const SizedBox(height: AppSizes.xxl),
              Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      text: cancelText,
                      type: CustomButtonType.outlined,
                      height: AppSizes.secondaryButtonHeight,
                      onPressed: () => Navigator.of(dialogContext).pop(false),
                    ),
                  ),
                  const SizedBox(width: AppSizes.sm),
                  Expanded(
                    child: CustomButton(
                      text: confirmText,
                      type: destructive
                          ? CustomButtonType.danger
                          : CustomButtonType.filled,
                      height: AppSizes.secondaryButtonHeight,
                      onPressed: () => Navigator.of(dialogContext).pop(true),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
  return result ?? false;
}
