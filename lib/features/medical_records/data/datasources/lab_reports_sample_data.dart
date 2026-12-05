import '../../domain/entities/lab_test_result.dart';

// TODO: بيانات تجريبية، استبدلها بنتايج التحاليل الحقيقية من الـ API.
const _labReports = <String, LabReport>{
  'lab-1': LabReport(
    doctorName: 'د. سارة منصور',
    doctorNote:
        'ارتفاع بسيط في كرات الدم البيضاء، غالبًا بسبب عدوى خفيفة. هنعيد التحليل بعد أسبوعين.',
    results: [
      LabTestResult(name: 'الهيموجلوبين', code: 'Hb', unit: 'g/dL', value: 13.8, min: 13.5, max: 17.5),
      LabTestResult(name: 'كرات الدم البيضاء', code: 'WBC', unit: '×10³/µL', value: 11.2, min: 4, max: 11),
      LabTestResult(name: 'كرات الدم الحمراء', code: 'RBC', unit: '×10⁶/µL', value: 4.9, min: 4.5, max: 5.9),
      LabTestResult(name: 'الصفائح الدموية', code: 'PLT', unit: '×10³/µL', value: 250, min: 150, max: 450),
      LabTestResult(name: 'الهيماتوكريت', code: 'HCT', unit: '%', value: 42, min: 41, max: 53),
    ],
  ),
  'lab-2': LabReport(
    doctorName: 'د. سارة منصور',
    results: [
      LabTestResult(name: 'إنزيم ALT', code: 'ALT', unit: 'U/L', value: 28, min: 7, max: 56),
      LabTestResult(name: 'إنزيم AST', code: 'AST', unit: 'U/L', value: 31, min: 10, max: 40),
      LabTestResult(name: 'الألبومين', code: 'ALB', unit: 'g/dL', value: 4.2, min: 3.5, max: 5),
      LabTestResult(name: 'البيليروبين الكلي', code: 'TBIL', unit: 'mg/dL', value: 0.8, min: 0.1, max: 1.2),
    ],
  ),
};

LabReport? labReportFor(String recordId) => _labReports[recordId];
