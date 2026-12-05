import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/utils/formaters.dart';
import '../../../../core/widgets/icon_tile.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../domain/entities/invoice.dart';

class InvoiceTile extends StatelessWidget {
  final Invoice invoice;
  final VoidCallback onTap;

  const InvoiceTile({super.key, required this.invoice, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.lg,
          vertical: AppSizes.md + 2,
        ),
        child: Row(
          children: [
            IconTile(icon: invoice.icon, size: 40, iconSize: 20),
            const SizedBox(width: AppSizes.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(invoice.title, style: textTheme.titleMedium?.copyWith(fontSize: 15)),
                  Text(
                    '${invoice.number} · ${invoice.dateLabel}',
                    style: textTheme.bodyMedium?.copyWith(fontSize: 13),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSizes.sm),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  Formatters.price(invoice.amount),
                  style: textTheme.titleMedium?.copyWith(fontSize: 15),
                ),
                const SizedBox(height: AppSizes.xs),
                invoice.isPaid
                    ? const StatusBadge(
                        text: 'مدفوعة',
                        background: Color(0xFFE3F3EA),
                        color: Color(0xFF1E6B42),
                      )
                    : const StatusBadge(
                        text: 'مستحقة',
                        background: Color(0xFFFCE3DC),
                        color: AppColors.error,
                      ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
