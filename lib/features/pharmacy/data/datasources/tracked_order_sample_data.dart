import '../../domain/entities/tracked_order.dart';

// TODO: بيانات تجريبية، استبدلها بحالة الطلب الحقيقية من الـ API.
const sampleTrackedOrder = TrackedOrder(
  number: '١٠٢٤٥',
  steps: [
    OrderStep(label: 'تم استلام الطلب', time: '٢:١٥ م'),
    OrderStep(label: 'تم تجهيز الطلب', time: '٢:٤٠ م'),
    OrderStep(label: 'في الطريق إليك', time: '٣:٠٥ م'),
    OrderStep(label: 'تم التوصيل'),
  ],
  currentStep: 2,
  expectedWindow: 'اليوم ٦:٠٠ – ٧:٠٠ م',
  courierName: 'محمود سعيد',
  courierPhone: '01200000000',
  lines: [
    OrderLine(name: 'فيتامين د٣ ٥٠٠٠ وحدة', quantity: 2, unitPrice: 85),
    OrderLine(name: 'مسكن للصداع ٥٠٠ مجم', quantity: 1, unitPrice: 35),
  ],
  deliveryFee: 20,
  address: 'شارع الجمهورية، بنها، القليوبية',
);
