import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SettingsState extends Equatable {
  final bool appointmentReminders;
  final bool labResults;
  final bool offers;
  final bool darkMode;

  const SettingsState({
    this.appointmentReminders = true,
    this.labResults = true,
    this.offers = false,
    this.darkMode = false,
  });

  SettingsState copyWith({
    bool? appointmentReminders,
    bool? labResults,
    bool? offers,
    bool? darkMode,
  }) {
    return SettingsState(
      appointmentReminders: appointmentReminders ?? this.appointmentReminders,
      labResults: labResults ?? this.labResults,
      offers: offers ?? this.offers,
      darkMode: darkMode ?? this.darkMode,
    );
  }

  @override
  List<Object?> get props => [appointmentReminders, labResults, offers, darkMode];
}

// TODO: احفظ الإعدادات في shared_preferences أو ابعتها للـ API.
class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit() : super(const SettingsState());

  void setAppointmentReminders(bool value) =>
      emit(state.copyWith(appointmentReminders: value));

  void setLabResults(bool value) => emit(state.copyWith(labResults: value));

  void setOffers(bool value) => emit(state.copyWith(offers: value));

  void setDarkMode(bool value) => emit(state.copyWith(darkMode: value));
}
