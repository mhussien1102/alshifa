import 'package:flutter/widgets.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/formaters.dart';
import '../../domain/entities/lab_test_result.dart';

String formatLabNumber(double value) {
  final text = value == value.roundToDouble()
      ? value.toInt().toString()
      : value.toString();
  return Formatters.digits(text).replaceAll('.', '٫');
}

extension LabTestResultUi on LabTestResult {
  String get rangeLabel => '${formatLabNumber(min)} – ${formatLabNumber(max)}';

  bool get isAbnormal => status != LabValueStatus.normal;

  Color get valueColor => isAbnormal ? AppColors.warningText : AppColors.textPrimary;
}
