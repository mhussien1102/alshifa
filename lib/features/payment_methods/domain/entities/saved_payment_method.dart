import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_colors.dart';

enum SavedPaymentType {
  card(LucideIcons.creditCard, ProductColorScheme.teal),
  wallet(LucideIcons.smartphone, ProductColorScheme.pink),
  cash(LucideIcons.banknote, ProductColorScheme.amber);

  const SavedPaymentType(this.icon, this.colors);
  final IconData icon;
  final ProductColorScheme colors;
}

class SavedPaymentMethod extends Equatable {
  final String id;
  final SavedPaymentType type;
  final String title;
  final String subtitle;
  final bool isDefault;

  const SavedPaymentMethod({
    required this.id,
    required this.type,
    required this.title,
    required this.subtitle,
    this.isDefault = false,
  });

  SavedPaymentMethod copyWith({bool? isDefault}) => SavedPaymentMethod(
        id: id,
        type: type,
        title: title,
        subtitle: subtitle,
        isDefault: isDefault ?? this.isDefault,
      );

  @override
  List<Object?> get props => [id, type, title, subtitle, isDefault];
}

/// بيانات البطاقة اللي بتظهر في الكارت الكبير (آخر ٤ أرقام بس).
class CardPreview {
  final String last4;
  final String holder;
  final String expiry;

  const CardPreview({
    required this.last4,
    required this.holder,
    required this.expiry,
  });
}
