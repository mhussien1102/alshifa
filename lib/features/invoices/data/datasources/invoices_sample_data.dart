import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../domain/entities/invoice.dart';

// TODO: هات الفواتير من الـ API.
final sampleInvoices = <Invoice>[
  Invoice(
    id: 'i1',
    number: 'INV-1042',
    title: 'تحاليل معمل',
    dateLabel: '٢ ديسمبر',
    amount: 350,
    isPaid: false,
    icon: LucideIcons.flaskConical,
  ),
  Invoice(
    id: 'i2',
    number: 'INV-1038',
    title: 'كشف باطنة',
    dateLabel: '٢٨ نوفمبر',
    amount: 400,
    isPaid: true,
    icon: LucideIcons.stethoscope,
  ),
  Invoice(
    id: 'i3',
    number: 'INV-1035',
    title: 'طلب صيدلية',
    dateLabel: '٢٥ نوفمبر',
    amount: 650,
    isPaid: true,
    icon: LucideIcons.pill,
  ),
  Invoice(
    id: 'i4',
    number: 'INV-1029',
    title: 'أشعة سينية',
    dateLabel: '١٨ نوفمبر',
    amount: 400,
    isPaid: true,
    icon: LucideIcons.scanLine,
  ),
];
