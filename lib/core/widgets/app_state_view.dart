import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../constants/app_colors.dart';
import '../constants/app_size.dart';

/// شاشة حالة (مفيش نت / حصلت مشكلة) بتتحط مكان محتوى الصفحة.
class AppStateView extends StatelessWidget {
  final IconData icon;
  final Color iconBackground;
  final Color iconColor;
  final String title;
  final String message;
  final String actionLabel;
  final VoidCallback onAction;
  final String? secondaryLabel;
  final VoidCallback? onSecondary;
  final String? footnote;

  const AppStateView({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    required this.onAction,
    this.actionLabel = 'حاول تاني',
    this.iconBackground = AppColors.disabledFill,
    this.iconColor = AppColors.textSecondary,
    this.secondaryLabel,
    this.onSecondary,
    this.footnote,
  });

  const AppStateView.offline({
    super.key,
    required this.onAction,
    this.onSecondary,
  })  : icon = LucideIcons.wifiOff,
        iconBackground = AppColors.disabledFill,
        iconColor = AppColors.textSecondary,
        title = 'مفيش اتصال بالإنترنت',
        message = 'اتأكد إن الواي فاي أو الداتا شغالة وجرب تاني.',
        actionLabel = 'حاول تاني',
        secondaryLabel = onSecondary == null ? null : 'عرض البيانات المحفوظة',
        footnote = null;

  const AppStateView.error({
    super.key,
    required this.onAction,
    this.onSecondary,
    this.footnote,
  })  : icon = LucideIcons.triangleAlert,
        iconBackground = const Color(0xFFFCE3DC),
        iconColor = AppColors.error,
        title = 'حصلت مشكلة',
        message = 'مقدرناش نحمّل البيانات دلوقتي. جرب تاني بعد شوية.',
        actionLabel = 'حاول تاني',
        secondaryLabel = onSecondary == null ? null : 'كلّم الدعم';

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: AppSizes.xxxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 112,
              height: 112,
              decoration: BoxDecoration(
                color: iconBackground,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 48, color: iconColor),
            ),
            const SizedBox(height: AppSizes.xl),
            Text(
              title,
              textAlign: TextAlign.center,
              style: textTheme.headlineMedium?.copyWith(fontSize: 22),
            ),
            const SizedBox(height: AppSizes.sm),
            Text(
              message,
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium?.copyWith(fontSize: 15),
            ),
            const SizedBox(height: AppSizes.xl),
            ElevatedButton.icon(
              onPressed: onAction,
              icon: const Icon(LucideIcons.refreshCw, size: 20),
              label: Text(actionLabel),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(0, 52),
                padding: const EdgeInsets.symmetric(horizontal: AppSizes.xxl),
              ),
            ),
            if (secondaryLabel != null && onSecondary != null) ...[
              const SizedBox(height: AppSizes.sm),
              TextButton(onPressed: onSecondary, child: Text(secondaryLabel!)),
            ],
            if (footnote != null)
              Text(
                footnote!,
                textDirection: TextDirection.ltr,
                style: textTheme.bodySmall,
              ),
          ],
        ),
      ),
    );
  }
}
