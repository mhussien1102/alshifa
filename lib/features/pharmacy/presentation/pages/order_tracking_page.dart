import 'package:flutter/material.dart';

import '../../data/datasources/tracked_order_sample_data.dart';
import '../widgets/order_tracking_view.dart';

class OrderTrackingPage extends StatelessWidget {
  const OrderTrackingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        bottom: false,
        child: OrderTrackingView(order: sampleTrackedOrder),
      ),
    );
  }
}
