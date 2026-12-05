import 'package:flutter/material.dart';

import '../../../../core/constants/app_size.dart';
import '../../domain/entities/onboarding_slide.dart';
import 'onboarding_art.dart';

class OnboardingSlideView extends StatelessWidget {
  final OnboardingSlide slide;

  const OnboardingSlideView({super.key, required this.slide});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        Expanded(
          child: Center(
            child: FittedBox(child: OnboardingArtView(art: slide.art)),
          ),
        ),
        Text(
          slide.title,
          textAlign: TextAlign.center,
          style: textTheme.headlineMedium?.copyWith(fontSize: 26),
        ),
        const SizedBox(height: AppSizes.md),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSizes.sm),
          child: Text(
            slide.body,
            textAlign: TextAlign.center,
            style: textTheme.bodyMedium?.copyWith(fontSize: 16, height: 1.7),
          ),
        ),
      ],
    );
  }
}
