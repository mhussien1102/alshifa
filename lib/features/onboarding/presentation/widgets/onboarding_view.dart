import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/widgets/app_logo.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../data/datasources/onboarding_slides_data.dart';
import '../utils/onboarding_actions.dart';
import 'onboarding_dots.dart';
import 'onboarding_slide_view.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  final _controller = PageController();
  int _page = 0;

  bool get _isLast => _page == onboardingSlides.length - 1;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _next() {
    if (_isLast) {
      finishOnboarding(context, toLogin: false);
      return;
    }
    _controller.nextPage(
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSizes.authPadding,
        AppSizes.xxl,
        AppSizes.authPadding,
        AppSizes.xxxl,
      ),
      child: Column(
        children: [
          SizedBox(
            height: AppSizes.circleButton,
            child: Row(
              children: [
                const AppLogo(size: 40),
                const SizedBox(width: AppSizes.sm + 2),
                Text(
                  'الشفاء',
                  style: textTheme.titleMedium?.copyWith(
                    fontSize: 18,
                    color: AppColors.primaryDark,
                  ),
                ),
                const Spacer(),
                if (!_isLast)
                  TextButton(
                    onPressed: () => finishOnboarding(context),
                    child: const Text('تخطي'),
                  ),
              ],
            ),
          ),
          Expanded(
            child: PageView.builder(
              controller: _controller,
              itemCount: onboardingSlides.length,
              onPageChanged: (page) => setState(() => _page = page),
              itemBuilder: (context, index) =>
                  OnboardingSlideView(slide: onboardingSlides[index]),
            ),
          ),
          const SizedBox(height: AppSizes.xxl),
          OnboardingDots(count: onboardingSlides.length, current: _page),
          const SizedBox(height: AppSizes.xxl),
          CustomButton(text: _isLast ? 'ابدأ الآن' : 'التالي', onPressed: _next),
          AnimatedSize(
            duration: const Duration(milliseconds: 200),
            child: _isLast
                ? Padding(
                    padding: const EdgeInsets.only(top: AppSizes.md),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'عندك حساب بالفعل؟',
                          style: textTheme.bodyMedium?.copyWith(fontSize: 14),
                        ),
                        TextButton(
                          onPressed: () => finishOnboarding(context),
                          child: const Text('تسجيل الدخول'),
                        ),
                      ],
                    ),
                  )
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }
}
