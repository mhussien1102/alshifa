import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';
import '../../data/datasources/family_sample_data.dart';
import '../../domain/entities/family_member.dart';

class FamilyState extends Equatable {
  final List<FamilyMember> members;
  final String bookingForId;

  const FamilyState({required this.members, required this.bookingForId});

  FamilyState copyWith({List<FamilyMember>? members, String? bookingForId}) {
    return FamilyState(
      members: members ?? this.members,
      bookingForId: bookingForId ?? this.bookingForId,
    );
  }

  @override
  List<Object?> get props => [members, bookingForId];
}

class FamilyCubit extends Cubit<FamilyState> {
  FamilyCubit()
      : super(
          FamilyState(
            members: sampleFamilyMembers,
            bookingForId: sampleFamilyMembers.first.id,
          ),
        );

  void selectBookingFor(String id) => emit(state.copyWith(bookingForId: id));

  void add({required String name, required String relation}) {
    const palette = ProductColorScheme.values;
    final member = FamilyMember(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      name: name,
      relation: relation,
      // TODO: رقم الملف هييجي من المستشفى بعد التسجيل.
      fileNumber: 'جديد',
      colors: palette[state.members.length % palette.length],
    );
    emit(state.copyWith(members: [...state.members, member]));
  }
}
