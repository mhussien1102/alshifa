import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/utils/formaters.dart';
import '../../../../core/widgets/app_chip.dart';
import '../../../../core/widgets/bottom_action_bar.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/grouped_card.dart';
import '../../../../core/widgets/sub_page_header.dart';
import '../cubit/invoices_cubit.dart';
import '../utils/invoices_actions.dart';
import 'invoice_tile.dart';
import 'invoices_summary.dart';

class InvoicesView extends StatelessWidget {
  const InvoicesView({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return BlocBuilder<InvoicesCubit, InvoicesState>(
      builder: (context, state) {
        final visible = state.visible;

        return Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSizes.screenPadding,
                  AppSizes.xxl,
                  AppSizes.screenPadding,
                  AppSizes.xl,
                ),
                children: [
                  const SubPageHeader(title: 'الفواتير'),
                  const SizedBox(height: AppSizes.lg),
                  InvoicesSummary(paid: state.paidTotal, due: state.dueTotal),
                  const SizedBox(height: AppSizes.md),
                  Wrap(
                    spacing: AppSizes.sm,
                    children: [
                      for (final filter in InvoiceFilter.values)
                        AppChip(
                          label: filter.label,
                          selected: filter == state.filter,
                          onTap: () =>
                              context.read<InvoicesCubit>().setFilter(filter),
                        ),
                    ],
                  ),
                  const SizedBox(height: AppSizes.md),
                  if (visible.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: AppSizes.xxxl),
                      child: Text(
                        'مفيش فواتير هنا',
                        textAlign: TextAlign.center,
                        style: textTheme.bodyMedium?.copyWith(fontSize: 15),
                      ),
                    )
                  else
                    GroupedCard(
                      children: [
                        for (final invoice in visible)
                          InvoiceTile(
                            key: ValueKey(invoice.id),
                            invoice: invoice,
                            onTap: () => downloadInvoice(context, invoice),
                          ),
                      ],
                    ),
                  const SizedBox(height: AppSizes.md),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        LucideIcons.download,
                        size: 16,
                        color: AppColors.textSecondary,
                      ),
                      const SizedBox(width: AppSizes.sm),
                      Text(
                        'دوس على أي فاتورة عشان تحملها PDF',
                        style: textTheme.bodyMedium?.copyWith(fontSize: 13),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            if (state.dueTotal > 0)
              BottomActionBar(
                child: CustomButton(
                  text: 'ادفع المستحق · ${Formatters.price(state.dueTotal)}',
                  onPressed: () => payDueInvoices(context),
                ),
              ),
          ],
        );
      },
    );
  }
}
