import 'package:equatable/equatable.dart';

class ProfileState extends Equatable {
  final String name;
  final String email;
  final String avatarUrl;
  final bool isSignedOut;

  const ProfileState({
    this.name = 'Otajonov Muhammadanas',
    this.email = 'otajonov@gmail.com',
    this.avatarUrl = '',
    this.isSignedOut = false,
  });

  ProfileState copyWith({
    String? name,
    String? email,
    String? avatarUrl,
    bool? isSignedOut,
  }) {
    return ProfileState(
      name: name ?? this.name,
      email: email ?? this.email,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      isSignedOut: isSignedOut ?? this.isSignedOut,
    );
  }

  @override
  List<Object?> get props => [name, email, avatarUrl, isSignedOut];
}