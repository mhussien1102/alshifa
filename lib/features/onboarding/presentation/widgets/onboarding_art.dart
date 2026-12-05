import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../domain/entities/onboarding_slide.dart';

class OnboardingArtView extends StatelessWidget {
  final OnboardingArt art;

  const OnboardingArtView({super.key, required this.art});

  @override
  Widget build(BuildContext context) {
    final (card, badges) = switch (art) {
      OnboardingArt.booking => (
          const _BookingCard(),
          const [
            _Badge(
              start: 18,
              top: 44,
              size: 64,
              color: AppColors.primaryDark,
              child: Text(
                'س',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
            _Badge(
              end: 30,
              bottom: 50,
              size: 52,
              color: AppColors.success,
              child: Icon(LucideIcons.check, size: 24, color: Colors.white),
            ),
          ],
        ),
      OnboardingArt.records => (
          const _RecordsCard(),
          const [
            _Badge(
              start: 22,
              top: 120,
              size: 60,
              color: AppColors.accent,
              radius: 18,
              child: Icon(
                LucideIcons.flaskConical,
                size: 26,
                color: AppColors.textPrimary,
              ),
            ),
            _Badge(
              end: 34,
              bottom: 44,
              size: 56,
              color: AppColors.primaryDark,
              child: Icon(LucideIcons.shieldCheck, size: 24, color: Colors.white),
            ),
          ],
        ),
      OnboardingArt.pharmacy => (
          const _PharmacyCard(),
          const [
            _Badge(
              start: 30,
              top: 64,
              size: 54,
              color: AppColors.accent,
              child: Icon(
                LucideIcons.mapPin,
                size: 24,
                color: AppColors.textPrimary,
              ),
            ),
            _Badge(
              start: 44,
              bottom: 46,
              size: 50,
              color: AppColors.error,
              child: Icon(LucideIcons.pill, size: 22, color: Colors.white),
            ),
          ],
        ),
    };

    return SizedBox(
      width: 300,
      height: 300,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          const Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: AppColors.primaryTint,
                shape: BoxShape.circle,
              ),
            ),
          ),
          const Positioned.fill(
            child: Padding(
              padding: EdgeInsets.all(36),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.primaryTintLight,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
          Center(child: card),
          ...badges,
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final double? start;
  final double? end;
  final double? top;
  final double? bottom;
  final double size;
  final Color color;
  final double? radius;
  final Widget child;

  const _Badge({
    this.start,
    this.end,
    this.top,
    this.bottom,
    required this.size,
    required this.color,
    this.radius,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return PositionedDirectional(
      start: start,
      end: end,
      top: top,
      bottom: bottom,
      child: Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: color,
          shape: radius == null ? BoxShape.circle : BoxShape.rectangle,
          borderRadius: radius == null ? null : BorderRadius.circular(radius!),
          border: Border.all(color: Colors.white, width: 4),
        ),
        child: child,
      ),
    );
  }
}

class _WhiteCard extends StatelessWidget {
  final double width;
  final double? height;
  final Widget child;

  const _WhiteCard({required this.width, this.height, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.all(AppSizes.md + 2),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSizes.radiusCard),
        border: Border.all(color: AppColors.border),
      ),
      child: child,
    );
  }
}

class _Line extends StatelessWidget {
  final double widthFactor;
  final double height;
  final Color color;

  const _Line({
    this.widthFactor = 1,
    this.height = 6,
    this.color = AppColors.disabledFill,
  });

  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
      alignment: AlignmentDirectional.centerStart,
      widthFactor: widthFactor,
      child: Container(
        height: height,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(AppSizes.radiusPill),
        ),
      ),
    );
  }
}

class _BookingCard extends StatelessWidget {
  const _BookingCard();

  @override
  Widget build(BuildContext context) {
    const days = [('سبت', '٢٤'), ('أحد', '٢٥'), ('اثنين', '٢٦'), ('ثلاثاء', '٢٧')];

    return _WhiteCard(
      width: 200,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Row(
            children: [
              Expanded(
                child: Text(
                  'أكتوبر ٢٠٢٦',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                ),
              ),
              Icon(LucideIcons.calendar, size: 18, color: AppColors.primary),
            ],
          ),
          const SizedBox(height: AppSizes.md),
          Row(
            children: [
              for (var i = 0; i < days.length; i++) ...[
                if (i > 0) const SizedBox(width: 6),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    decoration: BoxDecoration(
                      color: i == 1 ? AppColors.primary : AppColors.disabledFill,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        Text(
                          days[i].$1,
                          style: TextStyle(
                            fontSize: 9,
                            color: i == 1 ? Colors.white : AppColors.textSecondary,
                          ),
                        ),
                        Text(
                          days[i].$2,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: i == 1 ? Colors.white : AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: AppSizes.md),
          Row(
            children: [
              Expanded(child: _SlotPill(label: '٤:٣٠ م', selected: true)),
              const SizedBox(width: 6),
              Expanded(child: _SlotPill(label: '٥:٠٠ م')),
            ],
          ),
        ],
      ),
    );
  }
}

class _SlotPill extends StatelessWidget {
  final String label;
  final bool selected;

  const _SlotPill({required this.label, this.selected = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSizes.radiusPill),
        border: Border.all(
          color: selected ? AppColors.primary : AppColors.border,
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
          color: selected ? AppColors.primary : AppColors.textSecondary,
        ),
      ),
    );
  }
}

class _RecordsCard extends StatelessWidget {
  const _RecordsCard();

  @override
  Widget build(BuildContext context) {
    const bars = [
      (0.4, AppColors.primaryTintBorder),
      (0.7, AppColors.primary),
      (0.55, AppColors.primaryTintBorder),
      (0.9, AppColors.accent),
    ];

    return _WhiteCard(
      width: 160,
      height: 196,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: AppColors.primaryTint,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  LucideIcons.fileText,
                  size: 18,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(width: AppSizes.sm),
              const Expanded(child: _Line(height: 8, color: AppColors.textPrimary)),
            ],
          ),
          const SizedBox(height: AppSizes.sm + 2),
          const _Line(),
          const SizedBox(height: AppSizes.sm),
          const _Line(widthFactor: 0.8),
          const Spacer(),
          SizedBox(
            height: 60,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (var i = 0; i < bars.length; i++) ...[
                  if (i > 0) const SizedBox(width: AppSizes.sm),
                  Expanded(
                    child: FractionallySizedBox(
                      heightFactor: bars[i].$1,
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        decoration: BoxDecoration(
                          color: bars[i].$2,
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(6),
                            bottom: Radius.circular(2),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: AppSizes.sm),
          const _Line(widthFactor: 0.6),
        ],
      ),
    );
  }
}

class _PharmacyCard extends StatelessWidget {
  const _PharmacyCard();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 250,
      height: 220,
      child: Stack(
        children: [
          PositionedDirectional(
            start: 74,
            top: 0,
            child: Column(
              children: [
                Container(
                  width: 60,
                  height: 22,
                  decoration: const BoxDecoration(
                    color: AppColors.primaryDark,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(8),
                      bottom: Radius.circular(4),
                    ),
                  ),
                ),
                const SizedBox(height: AppSizes.xs),
                Container(
                  width: 92,
                  height: 140,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      LucideIcons.plus,
                      size: 28,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const PositionedDirectional(
            end: 0,
            bottom: 0,
            child: _WhiteCard(
              width: 112,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(LucideIcons.truck, size: 26, color: AppColors.primary),
                  SizedBox(height: 6),
                  Text(
                    'في الطريق إليك',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                  ),
                  SizedBox(height: 6),
                  _Progress(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Progress extends StatelessWidget {
  const _Progress();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppSizes.radiusPill),
      child: const LinearProgressIndicator(
        value: 0.7,
        minHeight: 6,
        color: AppColors.primary,
        backgroundColor: AppColors.disabledFill,
      ),
    );
  }
}
