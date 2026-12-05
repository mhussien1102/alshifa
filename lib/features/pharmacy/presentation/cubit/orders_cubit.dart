import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/datasources/orders_sample_data.dart';
import '../../domain/entities/order_summary.dart';

class OrdersCubit extends Cubit<List<OrderSummary>> {
  OrdersCubit() : super(sampleOrders);

  void cancel(String id) {
    emit([
      for (final order in state)
        order.id == id ? order.copyWith(status: OrderStatus.cancelled) : order,
    ]);
  }
}
