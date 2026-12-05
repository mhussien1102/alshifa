import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_size.dart';

/// بيعمل نبض خفيف لكل الـ [SkeletonBox] اللي جواه.
class SkeletonPulse extends StatefulWidget {
  final Widget child;

  const SkeletonPulse({super.key, required this.child});

  @override
  State<SkeletonPulse> createState() => _SkeletonPulseState();
}

class _SkeletonPulseState extends State<SkeletonPulse>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'جاري التحميل',
      child: FadeTransition(
        opacity: Tween<double>(begin: 1, end: 0.5).animate(_controller),
        child: ExcludeSemantics(child: widget.child),
      ),
    );
  }
}

class SkeletonBox extends StatelessWidget {
  final double? width;
  final double height;
  final double radius;
  final BoxShape shape;

  const SkeletonBox({
    super.key,
    this.width,
    this.height = 14,
    this.radius = AppSizes.sm,
  }) : shape = BoxShape.rectangle;

  const SkeletonBox.circle({super.key, required double size})
      : width = size,
        height = size,
        radius = 0,
        shape = BoxShape.circle;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.disabledFill,
        shape: shape,
        borderRadius:
            shape == BoxShape.circle ? null : BorderRadius.circular(radius),
      ),
    );
  }
}

/// هيكل قائمة كروت (زي قائمة الأطباء) لحد ما البيانات توصل.
class CardListSkeleton extends StatelessWidget {
  final int count;

  const CardListSkeleton({super.key, this.count = 3});

  @override
  Widget build(BuildContext context) {
    return SkeletonPulse(
      child: Column(
        children: [
          for (var i = 0; i < count; i++) ...[
            if (i > 0) const SizedBox(height: AppSizes.md),
            Container(
              padding: const EdgeInsets.all(AppSizes.lg),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppSizes.radiusCard),
                border: Border.all(color: AppColors.border),
              ),
              child: const Column(
                children: [
                  Row(
                    children: [
                      SkeletonBox.circle(size: AppSizes.avatar),
                      SizedBox(width: AppSizes.md + 2),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            FractionallySizedBox(
                              widthFactor: 0.6,
                              child: SkeletonBox(height: 16),
                            ),
                            SizedBox(height: AppSizes.sm),
                            FractionallySizedBox(
                              widthFactor: 0.4,
                              child: SkeletonBox(),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: AppSizes.md + 2),
                  Row(
                    children: [
                      Expanded(
                        child: SkeletonBox(
                          height: AppSizes.circleButton,
                          radius: AppSizes.radiusField,
                        ),
                      ),
                      SizedBox(width: AppSizes.sm),
                      Expanded(
                        child: SkeletonBox(
                          height: AppSizes.circleButton,
                          radius: AppSizes.radiusField,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
