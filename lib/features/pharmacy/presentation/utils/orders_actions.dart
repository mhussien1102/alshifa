import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/utils/ui_message.dart';
import '../../../../core/widgets/confirm_dialog.dart';
import '../../domain/entities/order_summary.dart';
import '../cubit/orders_cubit.dart';

void trackOrder(BuildContext context, OrderSummary order) {
  // TODO: ابعت رقم الطلب لما صفحة التتبّع تتربط بالـ API.
  context.push(AppRoutes.orderTracking);
}

Future<void> cancelOrder(BuildContext context, OrderSummary order) async {
  final confirmed = await showConfirmDialog(
    context,
    title: 'إلغاء الطلب؟',
    message: 'هيتلغي طلب رقم ${order.number}.',
    confirmText: 'إلغاء الطلب',
    destructive: true,
  );
  if (!confirmed || !context.mounted) return;
  context.read<OrdersCubit>().cancel(order.id);
  showAppMessage(context, 'تم إلغاء الطلب');
}

void reorder(BuildContext context) => context.go(AppRoutes.pharmacy);
