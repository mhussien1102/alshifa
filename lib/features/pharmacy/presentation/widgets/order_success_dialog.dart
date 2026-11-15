import 'package:flutter/material.dart';

import '../../../../core/widgets/success_dialog.dart';

class OrderSuccessDialog extends StatelessWidget {
  const OrderSuccessDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return const SuccessDialog(
      title: 'تم إتمام الطلب',
      message: 'شكرًا لك، تم استلام طلبك وسيتم تجهيزه وتوصيله في أقرب وقت.',
      buttonText: 'العودة إلى المتجر',
    );
  }
}