import 'package:flutter/material.dart';

import '../constants/app_size.dart';
import 'app_back_button.dart';

class SubPageHeader extends StatelessWidget {
  final String title;
  final Widget? trailing;

  const SubPageHeader({super.key, required this.title, this.trailing});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const AppBackButton(),
        const SizedBox(width: AppSizes.md),
        Expanded(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
        ),
        ?trailing,
      ],
    );
  }
}
