import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/utils/ui_message.dart';
import '../../../../core/widgets/add_outline_button.dart';
import '../../../../core/widgets/grouped_card.dart';
import '../../../../core/widgets/section_title.dart';
import '../../../../core/widgets/sub_page_header.dart';
import '../../data/datasources/payment_methods_sample_data.dart';
import '../../domain/entities/saved_payment_method.dart';
import '../cubit/payment_methods_cubit.dart';
import 'payment_method_row.dart';
import 'saved_card_visual.dart';

class PaymentMethodsView extends StatelessWidget {
  const PaymentMethodsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PaymentMethodsCubit, List<SavedPaymentMethod>>(
      builder: (context, methods) {
        return ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSizes.screenPadding,
            AppSizes.xxl,
            AppSizes.screenPadding,
            AppSizes.xxl,
          ),
          children: [
            const SubPageHeader(title: 'طرق الدفع'),
            const SizedBox(height: AppSizes.lg),
            const SavedCardVisual(card: sampleCardPreview),
            const SizedBox(height: AppSizes.xl),
            const SectionTitle('طرق محفوظة'),
            const SizedBox(height: AppSizes.md),
            GroupedCard(
              children: [
                for (final method in methods)
                  PaymentMethodRow(
                    key: ValueKey(method.id),
                    method: method,
                    onTap: () => context
                        .read<PaymentMethodsCubit>()
                        .setDefault(method.id),
                  ),
              ],
            ),
            const SizedBox(height: AppSizes.md),
            AddOutlineButton(
              label: 'إضافة بطاقة جديدة',
              // TODO: افتح بوابة الدفع (Paymob / Fawry) لإضافة بطاقة.
              onPressed: () =>
                  showAppMessage(context, 'إضافة البطاقات هتتاح مع بوابة الدفع'),
            ),
            const SizedBox(height: AppSizes.md),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  LucideIcons.lock,
                  size: 16,
                  color: AppColors.textSecondary,
                ),
                const SizedBox(width: AppSizes.sm),
                Flexible(
                  child: Text(
                    'بيانات البطاقة متشفّرة ومش بنحفظ رمز الأمان',
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(fontSize: 13),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
