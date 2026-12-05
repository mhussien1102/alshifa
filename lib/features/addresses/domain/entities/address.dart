import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

enum AddressType {
  home('البيت', LucideIcons.house),
  work('الشغل', LucideIcons.briefcase),
  other('تاني', LucideIcons.mapPin);

  const AddressType(this.label, this.icon);
  final String label;
  final IconData icon;
}

class Address extends Equatable {
  final String id;
  final AddressType type;
  final String details;
  final String phone;
  final bool isDefault;

  const Address({
    required this.id,
    required this.type,
    required this.details,
    required this.phone,
    this.isDefault = false,
  });

  Address copyWith({
    AddressType? type,
    String? details,
    String? phone,
    bool? isDefault,
  }) {
    return Address(
      id: id,
      type: type ?? this.type,
      details: details ?? this.details,
      phone: phone ?? this.phone,
      isDefault: isDefault ?? this.isDefault,
    );
  }

  @override
  List<Object?> get props => [id, type, details, phone, isDefault];
}
