import 'package:flutter/material.dart';

import '../../../../core/constants/app_size.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/icon_tile.dart';

class VisitSectionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget child;

  const VisitSectionCard({
    super.key,
    required this.icon,
    required this.title,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconTile(icon: icon, size: 36, iconSize: 18),
              const SizedBox(width: AppSizes.sm + 2),
              Text(title, style: Theme.of(context).textTheme.titleMedium),
            ],
          ),
          const SizedBox(height: AppSizes.sm + 2),
          child,
        ],
      ),
    );
  }
}
