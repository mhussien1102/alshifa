import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_size.dart';
import '../../../../core/widgets/add_outline_button.dart';
import '../../../../core/widgets/app_chip.dart';
import '../../../../core/widgets/grouped_card.dart';
import '../../../../core/widgets/info_banner.dart';
import '../../../../core/widgets/section_title.dart';
import '../../../../core/widgets/sub_page_header.dart';
import '../cubit/family_cubit.dart';
import '../utils/family_actions.dart';
import 'family_member_tile.dart';

class FamilyMembersView extends StatelessWidget {
  const FamilyMembersView({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<FamilyCubit>();

    return BlocBuilder<FamilyCubit, FamilyState>(
      builder: (context, state) {
        return ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSizes.screenPadding,
            AppSizes.xxl,
            AppSizes.screenPadding,
            AppSizes.xxl,
          ),
          children: [
            const SubPageHeader(title: 'أفراد العيلة'),
            const SizedBox(height: AppSizes.lg),
            const InfoBanner(
              icon: LucideIcons.users,
              text: 'احجز لأي حد في عيلتك، وتابع تحاليله ووصفاته من نفس حسابك.',
            ),
            const SizedBox(height: AppSizes.md),
            GroupedCard(
              children: [
                for (final member in state.members)
                  FamilyMemberTile(key: ValueKey(member.id), member: member),
              ],
            ),
            const SizedBox(height: AppSizes.md),
            AddOutlineButton(
              label: 'إضافة فرد من العيلة',
              onPressed: () => openAddMember(context),
            ),
            const SizedBox(height: AppSizes.xl),
            const SectionTitle('الحجز لمين؟'),
            const SizedBox(height: AppSizes.md),
            Wrap(
              spacing: AppSizes.sm,
              runSpacing: AppSizes.sm,
              children: [
                for (final member in state.members)
                  AppChip(
                    label: member.isAccountOwner ? 'أنا' : member.firstName,
                    selected: member.id == state.bookingForId,
                    onTap: () => cubit.selectBookingFor(member.id),
                  ),
              ],
            ),
            const SizedBox(height: AppSizes.sm),
            Text(
              'الاختيار ده بيظهر في شاشة حجز الموعد.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 13),
            ),
          ],
        );
      },
    );
  }
}
