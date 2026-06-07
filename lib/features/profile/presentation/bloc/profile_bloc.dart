import 'package:flutter_bloc/flutter_bloc.dart';
import 'profile_event.dart';
import 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileBloc() : super(const ProfileState()) {
    on<LoadProfileEvent>(_onLoadProfile);
    on<UpdateProfileEvent>(_onUpdateProfile);
    on<SignOutEvent>(_onSignOut);
    on<ToggleNotificationEvent>(_onToggleNotification);
    on<ChangeLanguageEvent>(_onChangeLanguage);
  }

  void _onLoadProfile(
      LoadProfileEvent event,
      Emitter<ProfileState> emit,
      ) {
    emit(const ProfileState());
  }

  void _onUpdateProfile(
      UpdateProfileEvent event,
      Emitter<ProfileState> emit,
      ) {
    emit(state.copyWith(
      name: event.name,
      email: event.email,
    ));
  }

  void _onSignOut(
      SignOutEvent event,
      Emitter<ProfileState> emit,
      ) {
    emit(state.copyWith(isSignedOut: true));
  }

  void _onToggleNotification(
      ToggleNotificationEvent event,
      Emitter<ProfileState> emit,
      ) {
    emit(state.copyWith(
      notificationsEnabled: !state.notificationsEnabled,
    ));
  }

  void _onChangeLanguage(
      ChangeLanguageEvent event,
      Emitter<ProfileState> emit,
      ) {
    emit(state.copyWith(language: event.language));
  }
}