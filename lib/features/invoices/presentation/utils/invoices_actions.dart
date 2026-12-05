import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/formaters.dart';
import '../../../../core/utils/ui_message.dart';
import '../../../../core/widgets/confirm_dialog.dart';
import '../../domain/entities/invoice.dart';
import '../cubit/invoices_cubit.dart';

Future<void> payDueInvoices(BuildContext context) async {
  final cubit = context.read<InvoicesCubit>();
  final total = cubit.state.dueTotal;
  final confirmed = await showConfirmDialog(
    context,
    title: 'دفع المستحق؟',
    message: 'هيتدفع ${Formatters.price(total)} بطريقة الدفع الافتراضية.',
    confirmText: 'ادفع',
  );
  if (!confirmed || !context.mounted) return;
  cubit.payAllDue();
  showAppMessage(context, 'تم الدفع');
}

// TODO: نزّل الفاتورة PDF من الـ API.
void downloadInvoice(BuildContext context, Invoice invoice) =>
    showAppMessage(context, 'تحميل ${invoice.number} هيتاح قريب');
