import '../../domain/entities/insurance_policy.dart';

// TODO: بيانات تجريبية، استبدلها ببيانات التأمين الحقيقية من الـ API.
final sampleInsurancePolicy = InsurancePolicy(
  company: 'شركة التأمين الطبي',
  policyNumber: '0000 0000 0000',
  validUntil: DateTime(2026, 12, 31),
  coverages: const [
    InsuranceCoverage(label: 'الكشوفات', percent: 80),
    InsuranceCoverage(label: 'التحاليل والأشعة', percent: 70),
    InsuranceCoverage(label: 'الأدوية', percent: 50),
  ],
);
