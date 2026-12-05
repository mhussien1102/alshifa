import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_size.dart';

/// كارت أبيض فيه عناصر ورا بعض، بينهم خط فاصل.
class GroupedCard extends StatelessWidget {
  final List<Widget> children;

  const GroupedCard({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusCard),
        side: const BorderSide(color: AppColors.border),
      ),
      child: Column(
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0) const Divider(height: 1, color: AppColors.disabledFill),
            children[i],
          ],
        ],
      ),
    );
  }
}
