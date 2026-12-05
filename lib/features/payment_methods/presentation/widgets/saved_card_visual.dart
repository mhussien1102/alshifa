import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../domain/entities/saved_payment_method.dart';

class SavedCardVisual extends StatelessWidget {
  final CardPreview card;

  const SavedCardVisual({super.key, required this.card});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final muted = Colors.white.withValues(alpha: 0.75);
    final value = textTheme.titleMedium?.copyWith(
      fontSize: 15,
      fontWeight: FontWeight.w600,
      color: Colors.white,
    );

    return Semantics(
      label: 'بطاقة تنتهي بـ ${card.last4}',
      child: Container(
        height: 190,
        clipBehavior: Clip.antiAlias,
        padding: const EdgeInsets.all(AppSizes.xl),
        decoration: BoxDecoration(
          color: AppColors.primaryDark,
          borderRadius: BorderRadius.circular(AppSizes.radiusCard),
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            PositionedDirectional(
              end: -60,
              top: -60,
              child: Container(
                width: 160,
                height: 160,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.06),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            ExcludeSemantics(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'بطاقة ائتمان',
                          style: textTheme.labelLarge?.copyWith(
                            fontSize: 15,
                            color: muted,
                          ),
                        ),
                      ),
                      Container(
                        width: 44,
                        height: 30,
                        decoration: BoxDecoration(
                          color: AppColors.accent,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                    ],
                  ),
                  Text(
                    '•••• •••• •••• ${card.last4}',
                    textDirection: TextDirection.ltr,
                    textAlign: TextAlign.right,
                    style: textTheme.headlineMedium?.copyWith(
                      fontSize: 22,
                      letterSpacing: 3,
                      color: Colors.white,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'اسم صاحب البطاقة',
                            style: textTheme.bodySmall?.copyWith(color: muted),
                          ),
                          Text(card.holder, style: value),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'تنتهي',
                            style: textTheme.bodySmall?.copyWith(color: muted),
                          ),
                          Text(
                            card.expiry,
                            textDirection: TextDirection.ltr,
                            style: value,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
