import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/widgets/app_card.dart';
import '../../domain/entities/tracked_order.dart';

class OrderTimeline extends StatelessWidget {
  final List<OrderStep> steps;
  final int currentStep;

  const OrderTimeline({
    super.key,
    required this.steps,
    required this.currentStep,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.lg,
        vertical: AppSizes.lg + 2,
      ),
      child: Column(
        children: [
          for (var i = 0; i < steps.length; i++)
            _TimelineStep(
              step: steps[i],
              done: i < currentStep,
              current: i == currentStep,
              isLast: i == steps.length - 1,
              lineDone: i < currentStep,
            ),
        ],
      ),
    );
  }
}

class _TimelineStep extends StatelessWidget {
  final OrderStep step;
  final bool done;
  final bool current;
  final bool isLast;
  final bool lineDone;

  const _TimelineStep({
    required this.step,
    required this.done,
    required this.current,
    required this.isLast,
    required this.lineDone,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final reached = done || current;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              _Dot(done: done, current: current),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    constraints: const BoxConstraints(minHeight: 30),
                    color: lineDone ? AppColors.primary : AppColors.border,
                  ),
                ),
            ],
          ),
          const SizedBox(width: AppSizes.md + 2),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                top: 2,
                bottom: isLast ? 0 : AppSizes.lg,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      step.label,
                      style: textTheme.labelLarge?.copyWith(
                        fontSize: 15,
                        fontWeight: current
                            ? FontWeight.w700
                            : reached
                                ? FontWeight.w600
                                : FontWeight.w500,
                        color: current
                            ? AppColors.primary
                            : reached
                                ? AppColors.textPrimary
                                : AppColors.textSecondary,
                      ),
                    ),
                  ),
                  if (reached && step.time != null)
                    Text(step.time!, style: textTheme.bodySmall?.copyWith(fontSize: 13)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  final bool done;
  final bool current;

  const _Dot({required this.done, required this.current});

  @override
  Widget build(BuildContext context) {
    const size = 26.0;
    if (done) {
      return Container(
        width: size,
        height: size,
        decoration: const BoxDecoration(
          color: AppColors.primary,
          shape: BoxShape.circle,
        ),
        child: const Icon(LucideIcons.check, size: 14, color: Colors.white),
      );
    }
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: current ? AppColors.primary : AppColors.surface,
        shape: BoxShape.circle,
        border: Border.all(
          color: current ? AppColors.primaryTint : AppColors.border,
          width: current ? 7 : 2,
        ),
      ),
    );
  }
}
