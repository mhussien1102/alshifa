import 'package:flutter/material.dart';

import '../../../../core/constants/app_size.dart';
import '../../../../core/widgets/icon_tile.dart';

class HospitalInfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const HospitalInfoRow({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.lg,
        vertical: AppSizes.md + 2,
      ),
      child: Row(
        children: [
          IconTile(icon: icon, size: 40, iconSize: 20),
          const SizedBox(width: AppSizes.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: textTheme.bodyMedium?.copyWith(fontSize: 13)),
                Text(
                  value,
                  style: textTheme.labelLarge?.copyWith(fontSize: 15),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
