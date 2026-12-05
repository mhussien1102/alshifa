import '../../../../core/constants/app_colors.dart';
import '../../domain/entities/med_reminder.dart';

const sampleMedReminders = <MedReminder>[
  MedReminder(
    id: 'r1',
    name: 'فيتامين د٣ ٥٠٠٠ وحدة',
    schedule: 'كل يوم · ٨:٠٠ ص',
    colors: ProductColorScheme.amber,
  ),
  MedReminder(
    id: 'r2',
    name: 'مكمل غذائي',
    schedule: 'مرتين يوميًا · ٢:٠٠ م و ٩:٠٠ م',
    colors: ProductColorScheme.teal,
  ),
];

const sampleTodayDoses = <MedDose>[
  MedDose(
    id: 'd1',
    reminderId: 'r1',
    name: 'فيتامين د٣ ٥٠٠٠ وحدة',
    time: '٨:٠٠ ص',
    note: 'بعد الفطار',
    taken: true,
  ),
  MedDose(
    id: 'd2',
    reminderId: 'r2',
    name: 'مكمل غذائي',
    time: '٢:٠٠ م',
    note: 'بعد الغدا',
    taken: true,
  ),
  MedDose(
    id: 'd3',
    reminderId: 'r2',
    name: 'مكمل غذائي',
    time: '٩:٠٠ م',
    note: 'بعد العشا',
  ),
];

const medTimingNotes = ['قبل الأكل', 'بعد الأكل', 'قبل النوم'];
