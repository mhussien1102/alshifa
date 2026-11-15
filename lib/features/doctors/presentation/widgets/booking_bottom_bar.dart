import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/summary_row.dart';

class BookingBottomBar extends StatelessWidget {
  final String summary;
  final VoidCallback onConfirm;

  const BookingBottomBar({
    super.key,
    required this.summary,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      shape: const Border(top: BorderSide(color: AppColors.border)),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSizes.screenPadding,
            AppSizes.lg,
            AppSizes.screenPadding,
            AppSizes.xxl,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SummaryRow(label: 'موعدك', value: summary),
              const SizedBox(height: AppSizes.md),
              CustomButton(text: 'تأكيد الحجز', onPressed: onConfirm),
            ],
          ),
        ),
      ),
    );
  }
}