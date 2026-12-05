import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_size.dart';
import '../../data/datasources/personal_info_sample_data.dart';

class BloodTypeField extends StatelessWidget {
  final String value;
  final ValueChanged<String> onChanged;

  const BloodTypeField({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('فصيلة الدم', style: textTheme.labelLarge),
        const SizedBox(height: AppSizes.sm),
        DropdownButtonFormField<String>(
          initialValue: value,
          icon: const Icon(LucideIcons.chevronDown, size: 20),
          style: textTheme.bodyLarge,
          borderRadius: BorderRadius.circular(AppSizes.radiusField),
          decoration: const InputDecoration(
            contentPadding: EdgeInsets.symmetric(
              horizontal: AppSizes.lg,
              vertical: 13,
            ),
          ),
          items: [
            for (final type in bloodTypes)
              DropdownMenuItem(
                value: type,
                child: Text(type, textDirection: TextDirection.ltr),
              ),
          ],
          onChanged: (selected) {
            if (selected != null) onChanged(selected);
          },
        ),
      ],
    );
  }
}
