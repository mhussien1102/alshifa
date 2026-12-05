import '../../domain/entities/saved_payment_method.dart';

const sampleCardPreview = CardPreview(
  last4: '4417',
  holder: 'أحمد محمود',
  expiry: '08/28',
);

const samplePaymentMethods = <SavedPaymentMethod>[
  SavedPaymentMethod(
    id: 'pm1',
    type: SavedPaymentType.card,
    title: 'بطاقة تنتهي بـ ٤٤١٧',
    subtitle: 'تنتهي ٠٨/٢٨',
    isDefault: true,
  ),
  SavedPaymentMethod(
    id: 'pm2',
    type: SavedPaymentType.wallet,
    title: 'فودافون كاش',
    subtitle: '010 •••• 0000',
  ),
  SavedPaymentMethod(
    id: 'pm3',
    type: SavedPaymentType.cash,
    title: 'كاش عند الاستلام',
    subtitle: 'ادفع للمندوب وقت التوصيل',
  ),
];
