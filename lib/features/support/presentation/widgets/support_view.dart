import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_size.dart';
import '../../../../core/widgets/app_search_bar.dart';
import '../../../../core/widgets/section_title.dart';
import '../../../../core/widgets/sub_page_header.dart';
import '../../data/datasources/support_sample_data.dart';
import '../utils/support_actions.dart';
import 'faq_list.dart';
import 'support_contact_tile.dart';

class SupportView extends StatefulWidget {
  const SupportView({super.key});

  @override
  State<SupportView> createState() => _SupportViewState();
}

class _SupportViewState extends State<SupportView> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final faqs = sampleFaqs.where((item) => item.matches(_query)).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSizes.screenPadding,
        AppSizes.xxl,
        AppSizes.screenPadding,
        AppSizes.xxl,
      ),
      children: [
        const SubPageHeader(title: 'الدعم والمساعدة'),
        const SizedBox(height: AppSizes.lg),
        AppSearchBar(
          hint: 'ابحث في الأسئلة الشائعة',
          onChanged: (value) => setState(() => _query = value),
        ),
        const SizedBox(height: AppSizes.lg),
        Row(
          children: [
            Expanded(
              child: SupportContactTile(
                icon: LucideIcons.messageCircle,
                title: 'محادثة مباشرة',
                subtitle: 'بنرد خلال دقايق',
                onTap: () => openLiveChat(context),
              ),
            ),
            const SizedBox(width: AppSizes.md),
            Expanded(
              child: SupportContactTile(
                icon: LucideIcons.phone,
                title: 'اتصل بنا',
                subtitle: supportHours,
                onTap: () => callSupport(context),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSizes.xl),
        const SectionTitle('الأسئلة الشائعة'),
        const SizedBox(height: AppSizes.sm + 2),
        if (faqs.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSizes.xxl),
            child: Text(
              'مفيش أسئلة مطابقة لبحثك',
              textAlign: TextAlign.center,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(fontSize: 15),
            ),
          )
        else
          FaqList(key: ValueKey(_query), items: faqs),
      ],
    );
  }
}
