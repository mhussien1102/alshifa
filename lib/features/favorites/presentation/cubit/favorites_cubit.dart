import 'package:flutter_bloc/flutter_bloc.dart';

/// IDs الأطباء المفضلين. متاح في كل التطبيق (متسجل في main).
// TODO: احفظها في الـ API أو shared_preferences.
class FavoritesCubit extends Cubit<Set<String>> {
  FavoritesCubit() : super(const {'1', '2', '3'});

  bool isFavorite(String doctorId) => state.contains(doctorId);

  void toggle(String doctorId) {
    final next = {...state};
    if (!next.remove(doctorId)) next.add(doctorId);
    emit(next);
  }
}
