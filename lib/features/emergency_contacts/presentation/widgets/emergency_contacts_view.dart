import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/utils/formaters.dart';
import '../../../../core/widgets/info_banner.dart';
import '../../../../core/widgets/sub_page_header.dart';
import '../../data/datasources/emergency_contacts_sample_data.dart';
import '../../domain/entities/emergency_contact.dart';
import '../cubit/emergency_contacts_cubit.dart';
import '../utils/emergency_contacts_actions.dart';
import 'add_contact_button.dart';
import 'emergency_contact_card.dart';

class EmergencyContactsView extends StatelessWidget {
  const EmergencyContactsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EmergencyContactsCubit, List<EmergencyContact>>(
      builder: (context, contacts) {
        final canAdd = context.read<EmergencyContactsCubit>().canAdd;

        return ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSizes.screenPadding,
            AppSizes.xxl,
            AppSizes.screenPadding,
            AppSizes.xxl,
          ),
          children: [
            const SubPageHeader(title: 'جهات اتصال الطوارئ'),
            const SizedBox(height: AppSizes.lg),
            const InfoBanner(
              icon: LucideIcons.shield,
              text: 'هنبلّغ الأشخاص دول لو حصلت حالة طوارئ أثناء زيارتك للمستشفى.',
            ),
            const SizedBox(height: AppSizes.md),
            for (final contact in contacts) ...[
              EmergencyContactCard(
                key: ValueKey(contact.id),
                contact: contact,
                onCall: () => callContact(context, contact),
                onEdit: () => openContactForm(context, contact: contact),
              ),
              const SizedBox(height: AppSizes.md),
            ],
            if (canAdd) AddContactButton(onPressed: () => openContactForm(context)),
            const SizedBox(height: AppSizes.md),
            Text(
              'تقدر تضيف لحد ${Formatters.digits(maxEmergencyContacts)} جهات اتصال',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
            ),
          ],
        );
      },
    );
  }
}
