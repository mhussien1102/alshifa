enum OnboardingArt { booking, records, pharmacy }

class OnboardingSlide {
  final OnboardingArt art;
  final String title;
  final String body;

  const OnboardingSlide({
    required this.art,
    required this.title,
    required this.body,
  });
}
