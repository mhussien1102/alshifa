import '../../domain/entities/prescription.dart';

// TODO: بيانات تجريبية، استبدلها بالوصفات الحقيقية من الـ API.
// الجرعات هنا مش حقيقية، اعرضها زي ما الطبيب كاتبها بالظبط.
final _prescriptions = <String, Prescription>{
  'rx-1': Prescription(
    doctorSpecialty: 'أخصائي طب الأطفال',
    validUntil: DateTime(2026, 11, 16),
    medicines: const [
      PrescribedMedicine(
        name: 'دواء الضغط',
        form: 'أقراص',
        dosage: 'حسب تعليمات الطبيب',
        timings: ['صباحًا'],
        duration: 'لحد المتابعة الجاية',
      ),
    ],
    instructions: 'تعليمات الطبيب الإضافية هتظهر هنا.',
  ),
  'rx-2': Prescription(
    doctorSpecialty: 'استشاري الباطنة',
    validUntil: DateTime(2026, 11, 10),
    medicines: const [
      PrescribedMedicine(
        name: 'فيتامين د٣ ٥٠٠٠ وحدة',
        form: 'كبسولات',
        dosage: 'حسب تعليمات الطبيب',
        timings: ['صباحًا', 'بعد الأكل'],
        duration: 'حسب الوصفة',
        isTablet: false,
      ),
      PrescribedMedicine(
        name: 'مكمل غذائي',
        form: 'أقراص',
        dosage: 'حسب تعليمات الطبيب',
        timings: ['صباحًا', 'مساءً'],
        duration: 'حسب الوصفة',
      ),
    ],
    instructions: 'تعليمات الطبيب الإضافية هتظهر هنا.',
  ),
};

Prescription? prescriptionFor(String recordId) => _prescriptions[recordId];
