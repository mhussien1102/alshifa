import 'package:flutter/material.dart';

import '../../../../core/constants/app_size.dart';
import '../../../../core/widgets/selectable_option.dart';
import '../../domain/entities/visit_type.dart';

class VisitTypeSelector extends StatelessWidget {
  final VisitType selected;
  final ValueChanged<VisitType> onChanged;

  const VisitTypeSelector({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: SelectableOption(
            label: 'في المستشفى',
            height: AppSizes.buttonHeight,
            selected: selected == VisitType.inHospital,
            onTap: () => onChanged(VisitType.inHospital),
          ),
        ),
        const SizedBox(width: AppSizes.sm),
        Expanded(
          child: SelectableOption(
            label: 'استشارة فيديو',
            height: AppSizes.buttonHeight,
            selected: selected == VisitType.video,
            onTap: () => onChanged(VisitType.video),
          ),
        ),
      ],
    );
  }
}