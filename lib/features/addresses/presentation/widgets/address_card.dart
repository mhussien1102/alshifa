import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/widgets/icon_tile.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../domain/entities/address.dart';

class AddressCard extends StatelessWidget {
  final Address address;
  final VoidCallback onSelect;
  final VoidCallback onEdit;

  const AddressCard({
    super.key,
    required this.address,
    required this.onSelect,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final selected = address.isDefault;

    return Semantics(
      selected: selected,
      child: Material(
        color: selected ? AppColors.primaryTintLight : AppColors.surface,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusCard),
          side: BorderSide(
            color: selected ? AppColors.primary : AppColors.border,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: InkWell(
          onTap: onSelect,
          child: Padding(
            padding: const EdgeInsets.all(AppSizes.lg),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconTile(icon: address.type.icon, size: 44, iconSize: 22),
                const SizedBox(width: AppSizes.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              address.type.label,
                              style: textTheme.titleMedium?.copyWith(fontSize: 17),
                            ),
                          ),
                          if (selected) ...[
                            const SizedBox(width: AppSizes.sm),
                            const StatusBadge(text: 'الافتراضي'),
                          ],
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(address.details, style: textTheme.bodyMedium),
                      Text(
                        address.phone,
                        textDirection: TextDirection.ltr,
                        style: textTheme.bodyMedium?.copyWith(fontSize: 13),
                      ),
                      TextButton.icon(
                        onPressed: onEdit,
                        icon: const Icon(LucideIcons.pencil, size: 16),
                        label: const Text('تعديل'),
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: const Size(0, 36),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                      ),
                    ],
                  ),
                ),
                _Radio(selected: selected),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Radio extends StatelessWidget {
  final bool selected;

  const _Radio({required this.selected});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 22,
      height: 22,
      decoration: BoxDecoration(
        color: AppColors.surface,
        shape: BoxShape.circle,
        border: Border.all(
          color: selected ? AppColors.primary : AppColors.border,
          width: selected ? 6 : 2,
        ),
      ),
    );
  }
}
