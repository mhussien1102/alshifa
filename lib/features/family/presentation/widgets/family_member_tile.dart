import 'package:flutter/material.dart';

import '../../../../core/constants/app_size.dart';
import '../../../../core/widgets/initial_avatar.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../domain/entities/family_member.dart';

class FamilyMemberTile extends StatelessWidget {
  final FamilyMember member;

  const FamilyMemberTile({super.key, required this.member});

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
          InitialAvatar(
            name: member.name,
            size: AppSizes.emergencyButton,
            background: member.colors.background,
            color: member.colors.icon,
          ),
          const SizedBox(width: AppSizes.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(member.name, style: textTheme.titleMedium),
                    ),
                    if (member.isAccountOwner) ...[
                      const SizedBox(width: AppSizes.sm),
                      const StatusBadge(text: 'أنت'),
                    ],
                  ],
                ),
                Text(
                  '${member.relation} · ملف رقم ${member.fileNumber}',
                  style: textTheme.bodyMedium?.copyWith(fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
