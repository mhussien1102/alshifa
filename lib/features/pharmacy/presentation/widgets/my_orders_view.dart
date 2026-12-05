import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_size.dart';
import '../../../../core/widgets/app_segmented_tabs.dart';
import '../../../../core/widgets/sub_page_header.dart';
import '../../domain/entities/order_summary.dart';
import '../cubit/orders_cubit.dart';
import '../utils/orders_actions.dart';
import 'order_card.dart';

enum _OrdersTab { active, past }

class MyOrdersView extends StatefulWidget {
  const MyOrdersView({super.key});

  @override
  State<MyOrdersView> createState() => _MyOrdersViewState();
}

class _MyOrdersViewState extends State<MyOrdersView> {
  _OrdersTab _tab = _OrdersTab.active;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OrdersCubit, List<OrderSummary>>(
      builder: (context, orders) {
        final visible = orders
            .where((o) => o.isActive == (_tab == _OrdersTab.active))
            .toList();

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSizes.screenPadding,
                AppSizes.xxl,
                AppSizes.screenPadding,
                AppSizes.lg,
              ),
              child: Column(
                children: [
                  const SubPageHeader(title: 'طلباتي'),
                  const SizedBox(height: AppSizes.lg),
                  AppSegmentedTabs<_OrdersTab>(
                    values: _OrdersTab.values,
                    selected: _tab,
                    labelOf: (tab) =>
                        tab == _OrdersTab.active ? 'الحالية' : 'السابقة',
                    onSelected: (tab) => setState(() => _tab = tab),
                  ),
                ],
              ),
            ),
            Expanded(
              child: visible.isEmpty
                  ? Center(
                      child: Text(
                        _tab == _OrdersTab.active
                            ? 'مفيش طلبات حالية'
                            : 'مفيش طلبات سابقة',
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(fontSize: 15),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(
                        AppSizes.screenPadding,
                        0,
                        AppSizes.screenPadding,
                        AppSizes.xxl,
                      ),
                      itemCount: visible.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: AppSizes.md),
                      itemBuilder: (context, index) {
                        final order = visible[index];
                        return OrderCard(
                          key: ValueKey(order.id),
                          order: order,
                          onTrack: () => trackOrder(context, order),
                          onCancel: () => cancelOrder(context, order),
                          onReorder: () => reorder(context),
                        );
                      },
                    ),
            ),
          ],
        );
      },
    );
  }
}
