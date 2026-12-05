import '../../../../core/constants/app_colors.dart';
import '../../domain/entities/order_summary.dart';

// TODO: بيانات تجريبية، استبدلها بطلبات المستخدم من الـ API.
const sampleOrders = <OrderSummary>[
  OrderSummary(
    id: 'o1',
    number: '١٠٢٤٥',
    placedAt: 'اليوم · ٢:١٥ م',
    status: OrderStatus.onTheWay,
    itemsCount: 3,
    total: 225,
    previews: [ProductColorScheme.amber, ProductColorScheme.teal],
  ),
  OrderSummary(
    id: 'o2',
    number: '١٠٢٣٨',
    placedAt: 'اليوم · ١٢:٤٠ م',
    status: OrderStatus.preparing,
    itemsCount: 1,
    total: 80,
    previews: [ProductColorScheme.purple],
  ),
  OrderSummary(
    id: 'o3',
    number: '١٠١٩٠',
    placedAt: '٢٨ سبتمبر ٢٠٢٦',
    status: OrderStatus.delivered,
    itemsCount: 2,
    total: 145,
    previews: [ProductColorScheme.teal, ProductColorScheme.pink],
  ),
  OrderSummary(
    id: 'o4',
    number: '١٠١٥٢',
    placedAt: '١٥ سبتمبر ٢٠٢٦',
    status: OrderStatus.cancelled,
    itemsCount: 1,
    total: 60,
    previews: [ProductColorScheme.purple],
  ),
];
