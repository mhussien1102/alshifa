import 'package:equatable/equatable.dart';

import '../../../../core/constants/app_colors.dart';

enum OrderStatus { preparing, onTheWay, delivered, cancelled }

class OrderSummary extends Equatable {
  final String id;
  final String number;
  final String placedAt;
  final OrderStatus status;
  final int itemsCount;
  final num total;
  final List<ProductColorScheme> previews;

  const OrderSummary({
    required this.id,
    required this.number,
    required this.placedAt,
    required this.status,
    required this.itemsCount,
    required this.total,
    required this.previews,
  });

  bool get isActive =>
      status == OrderStatus.preparing || status == OrderStatus.onTheWay;

  OrderSummary copyWith({OrderStatus? status}) {
    return OrderSummary(
      id: id,
      number: number,
      placedAt: placedAt,
      status: status ?? this.status,
      itemsCount: itemsCount,
      total: total,
      previews: previews,
    );
  }

  @override
  List<Object?> get props =>
      [id, number, placedAt, status, itemsCount, total, previews];
}
