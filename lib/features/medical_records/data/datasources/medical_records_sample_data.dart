import '../../domain/entities/medical_record.dart';

final sampleMedicalRecords = <MedicalRecord>[
  MedicalRecord(
    id: 'lab-1',
    category: RecordCategory.labs,
    title: 'صورة دم كاملة',
    date: DateTime(2026, 10, 18),
    status: RecordStatus.ready,
  ),
  MedicalRecord(
    id: 'lab-2',
    category: RecordCategory.labs,
    title: 'وظائف الكبد',
    date: DateTime(2026, 10, 18),
    status: RecordStatus.ready,
  ),
  MedicalRecord(
    id: 'lab-3',
    category: RecordCategory.labs,
    title: 'السكر التراكمي',
    date: DateTime(2026, 10, 19),
    status: RecordStatus.processing,
  ),
  MedicalRecord(
    id: 'lab-4',
    category: RecordCategory.labs,
    title: 'تحليل بول',
    date: DateTime(2026, 10, 12),
    status: RecordStatus.ready,
  ),
  MedicalRecord(
    id: 'rad-1',
    category: RecordCategory.radiology,
    title: 'أشعة سينية على الصدر',
    date: DateTime(2026, 10, 15),
    status: RecordStatus.ready,
  ),
  MedicalRecord(
    id: 'rad-2',
    category: RecordCategory.radiology,
    title: 'رنين مغناطيسي على الركبة',
    date: DateTime(2026, 10, 20),
    status: RecordStatus.processing,
  ),
  MedicalRecord(
    id: 'rx-1',
    category: RecordCategory.prescriptions,
    title: 'وصفة متابعة الضغط',
    date: DateTime(2026, 10, 16),
    status: RecordStatus.ready,
    doctorName: 'د. منى فاروق',
  ),
  MedicalRecord(
    id: 'rx-2',
    category: RecordCategory.prescriptions,
    title: 'وصفة فيتامينات',
    date: DateTime(2026, 10, 10),
    status: RecordStatus.ready,
    doctorName: 'د. سارة منصور',
  ),
];
