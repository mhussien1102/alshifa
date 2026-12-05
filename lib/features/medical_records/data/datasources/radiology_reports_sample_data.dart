import '../../domain/entities/radiology_report.dart';

// TODO: بيانات تجريبية، استبدلها بتقارير الأشعة الحقيقية من الـ API.
const _reports = <String, RadiologyReport>{
  'rad-1': RadiologyReport(
    radiologistName: 'أخصائي الأشعة',
    imagesCount: 3,
    findings: 'ملاحظات أخصائي الأشعة على الصور هتظهر هنا كما هي مكتوبة في التقرير.',
    impression: 'خلاصة التقرير هتظهر هنا.',
  ),
};

RadiologyReport? radiologyReportFor(String recordId) => _reports[recordId];
