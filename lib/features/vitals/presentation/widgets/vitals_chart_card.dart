import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/widgets/app_card.dart';
import '../../domain/entities/vital_reading.dart';

const _normalBand = Color(0xFFE3F3EA);

class VitalsChartCard extends StatelessWidget {
  final VitalType type;
  final List<VitalReading> readings;

  const VitalsChartCard({super.key, required this.type, required this.readings});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text('آخر ٧ قراءات', style: textTheme.titleMedium),
              ),
              if (type.hasNormalRange) ...[
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: _normalBand,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                const SizedBox(width: AppSizes.xs + 2),
                Text('المعدل الطبيعي', style: textTheme.bodySmall),
              ],
            ],
          ),
          const SizedBox(height: AppSizes.md),
          Semantics(
            label: 'رسم ${type.label} لآخر ${readings.length} قراءات',
            child: SizedBox(
              height: 150,
              // الرسم من الشمال لليمين: الأقدم على الشمال والأحدث على اليمين.
              child: CustomPaint(
                painter: _VitalsChartPainter(readings: readings, type: type),
              ),
            ),
          ),
          const SizedBox(height: AppSizes.sm),
          Directionality(
            textDirection: TextDirection.ltr,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                for (final r in readings)
                  Text(r.dayLabel, style: textTheme.bodySmall?.copyWith(fontSize: 10)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _VitalsChartPainter extends CustomPainter {
  final List<VitalReading> readings;
  final VitalType type;

  const _VitalsChartPainter({required this.readings, required this.type});

  @override
  void paint(Canvas canvas, Size size) {
    if (readings.isEmpty) return;
    const pad = 10.0;
    final values = readings.map((r) => r.value).toList();
    var minV = values.reduce(math.min);
    var maxV = values.reduce(math.max);
    if (type.hasNormalRange) {
      minV = math.min(minV, type.normalMin!);
      maxV = math.max(maxV, type.normalMax!);
    }
    final span = (maxV - minV).abs() < 0.001 ? 1.0 : maxV - minV;
    minV -= span * 0.1;
    maxV += span * 0.1;

    double x(int i) => readings.length == 1
        ? size.width / 2
        : pad + i * (size.width - 2 * pad) / (readings.length - 1);
    double y(double v) =>
        pad + (maxV - v) / (maxV - minV) * (size.height - 2 * pad);

    if (type.hasNormalRange) {
      canvas.drawRect(
        Rect.fromLTRB(0, y(type.normalMax!), size.width, y(type.normalMin!)),
        Paint()..color = _normalBand,
      );
    }

    final line = Path()..moveTo(x(0), y(values[0]));
    for (var i = 1; i < values.length; i++) {
      line.lineTo(x(i), y(values[i]));
    }
    final area = Path.from(line)
      ..lineTo(x(values.length - 1), size.height)
      ..lineTo(x(0), size.height)
      ..close();
    canvas.drawPath(
      area,
      Paint()..color = AppColors.primary.withValues(alpha: 0.08),
    );
    canvas.drawPath(
      line,
      Paint()
        ..color = AppColors.primary
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5
        ..strokeJoin = StrokeJoin.round,
    );

    for (var i = 0; i < values.length; i++) {
      final isLast = i == values.length - 1;
      final center = Offset(x(i), y(values[i]));
      canvas.drawCircle(
        center,
        isLast ? 5 : 3.5,
        Paint()..color = isLast ? AppColors.primary : Colors.white,
      );
      canvas.drawCircle(
        center,
        isLast ? 5 : 3.5,
        Paint()
          ..color = AppColors.primary
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _VitalsChartPainter old) =>
      old.readings != readings || old.type != type;
}
