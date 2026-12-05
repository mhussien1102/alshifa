import '../../domain/entities/onboarding_slide.dart';

const onboardingSlides = <OnboardingSlide>[
  OnboardingSlide(
    art: OnboardingArt.booking,
    title: 'احجز موعدك في دقيقة',
    body: 'اختار الطبيب والتخصص والميعاد اللي يناسبك، من غير طوابير ولا انتظار.',
  ),
  OnboardingSlide(
    art: OnboardingArt.records,
    title: 'سجلك الطبي معاك في أي وقت',
    body:
        'التحاليل والأشعة والوصفات في مكان واحد آمن، وتقدر تشاركها مع طبيبك بضغطة.',
  ),
  OnboardingSlide(
    art: OnboardingArt.pharmacy,
    title: 'أدويتك توصلك لحد البيت',
    body:
        'اطلب من صيدلية المستشفى وادفع بالطريقة اللي تريحك، وتابع طلبك خطوة بخطوة.',
  ),
];
