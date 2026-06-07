import 'package:equatable/equatable.dart';

class ProfileState extends Equatable {
  final String name;
  final String email;
  final String avatarUrl;
  final bool isSignedOut;
  final bool isLoading;
  final String? errorMessage;
  final bool notificationsEnabled;
  final String language;

  const ProfileState({
    this.name = 'Otajonov Muhammadanas',
    this.email = 'otajonov@gmail.com',
    this.avatarUrl = '',
    this.isSignedOut = false,
    this.isLoading = false,
    this.errorMessage,
    this.notificationsEnabled = true,
    this.language = 'English',
  });

  ProfileState copyWith({
    String? name,
    String? email,
    String? avatarUrl,
    bool? isSignedOut,
    bool? isLoading,
    String? errorMessage,
    bool? notificationsEnabled,
    String? language,
  }) {
    return ProfileState(
      name: name ?? this.name,
      email: email ?? this.email,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      isSignedOut: isSignedOut ?? this.isSignedOut,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      language: language ?? this.language,
    );
  }

  @override
  List<Object?> get props => [
    name,
    email,
    avatarUrl,
    isSignedOut,
    isLoading,
    errorMessage,
    notificationsEnabled,
    language,
  ];
}