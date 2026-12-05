import '../../domain/entities/doctor_profile.dart';

// TODO: بيانات تجريبية، استبدلها ببيانات الأطباء الحقيقية من الـ API.
const _defaultProfile = DoctorProfile(
  rating: 4.8,
  reviewsCount: 120,
  experienceYears: 12,
  patientsCount: 1200,
  consultationMinutes: 20,
  price: 350,
  about:
      'بيتابع حالات الباطنة العامة والسكر والضغط، وبيهتم بالمتابعة الدورية والتشخيص المبكر.',
  clinic: 'المبنى الرئيسي · الدور الثاني',
  workingDays: 'السبت – الخميس',
  nextSlots: ['اليوم ٤:٣٠ م', 'اليوم ٥:٠٠ م', 'غدًا ١٠:٠٠ ص'],
);

const _profiles = <String, DoctorProfile>{
  '2': DoctorProfile(
    rating: 4.9,
    reviewsCount: 210,
    experienceYears: 18,
    patientsCount: 2500,
    consultationMinutes: 25,
    price: 450,
    about: 'متخصص في أمراض القلب وقصور الشرايين ومتابعة مرضى الضغط المزمن.',
    clinic: 'مبنى القلب · الدور الأول',
    workingDays: 'الأحد – الأربعاء',
    nextSlots: ['غدًا ١٠:٠٠ ص', 'غدًا ١١:٣٠ ص'],
  ),
  '3': DoctorProfile(
    rating: 4.7,
    reviewsCount: 95,
    experienceYears: 9,
    patientsCount: 900,
    consultationMinutes: 20,
    price: 300,
    about: 'بتتابع نمو الأطفال والتطعيمات وأمراض الجهاز التنفسي عند الأطفال.',
    clinic: 'مبنى الأطفال · الدور الأرضي',
    workingDays: 'السبت – الأربعاء',
    nextSlots: ['غدًا ١٢:٣٠ م', 'غدًا ٢:٠٠ م'],
  ),
};

DoctorProfile profileFor(String doctorId) =>
    _profiles[doctorId] ?? _defaultProfile;
