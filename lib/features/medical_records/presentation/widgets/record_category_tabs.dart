import 'package:flutter/material.dart';

import '../../../../core/widgets/app_segmented_tabs.dart';
import '../../domain/entities/medical_record.dart';
import '../utils/medical_record_ui.dart';

class RecordCategoryTabs extends StatelessWidget {
  final RecordCategory selected;
  final ValueChanged<RecordCategory> onSelected;

  const RecordCategoryTabs({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return AppSegmentedTabs<RecordCategory>(
      values: RecordCategory.values,
      selected: selected,
      labelOf: (category) => category.label,
      onSelected: onSelected,
    );
  }
}
