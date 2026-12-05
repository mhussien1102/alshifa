import 'dart:math';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/formaters.dart';
import '../../data/datasources/sample_user_data.dart';
import '../../domain/entities/user_summary.dart';

class UserCubit extends Cubit<UserSummary> {
  UserCubit() : super(sampleUser);

  void register(String name) {
    emit(UserSummary(name: name.trim(), fileNumber: _newFileNumber()));
  }

  void updateName(String name) {
    emit(UserSummary(name: name.trim(), fileNumber: state.fileNumber));
  }

  String _newFileNumber() {
    final number = Random().nextInt(1000000).toString().padLeft(6, '0');
    return Formatters.digits(number);
  }
}
