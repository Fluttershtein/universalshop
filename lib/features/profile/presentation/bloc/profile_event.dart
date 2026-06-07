import 'package:equatable/equatable.dart';

abstract class ProfileEvent extends Equatable {
  const ProfileEvent();

  @override
  List<Object?> get props => [];
}

class LoadProfileEvent extends ProfileEvent {
  const LoadProfileEvent();
}

class UpdateProfileEvent extends ProfileEvent {
  final String name;
  final String email;

  const UpdateProfileEvent({
    required this.name,
    required this.email,
  });

  @override
  List<Object?> get props => [name, email];
}

class SignOutEvent extends ProfileEvent {
  const SignOutEvent();
}

class ToggleNotificationEvent extends ProfileEvent {
  const ToggleNotificationEvent();
}

class ChangeLanguageEvent extends ProfileEvent {
  final String language;

  const ChangeLanguageEvent({required this.language});

  @override
  List<Object?> get props => [language];
}