import 'package:equatable/equatable.dart';

import '../../../../core/constants/app_colors.dart';

class FamilyMember extends Equatable {
  final String id;
  final String name;
  final String relation;
  final String fileNumber;
  final bool isAccountOwner;
  final ProductColorScheme colors;

  const FamilyMember({
    required this.id,
    required this.name,
    required this.relation,
    required this.fileNumber,
    required this.colors,
    this.isAccountOwner = false,
  });

  /// الاسم الأول بس، للاختيارات القصيرة.
  String get firstName => name.split(' ').first;

  @override
  List<Object?> get props =>
      [id, name, relation, fileNumber, isAccountOwner, colors];
}
