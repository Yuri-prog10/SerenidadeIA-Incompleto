import 'dart:typed_data';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class UserProfile {
  final String name;
  final String email;
  final String bio;
  final Uint8List? profileImage;
  final String? avatarEmoji;

  UserProfile({
    required this.name,
    this.email = '',
    this.bio = '',
    this.profileImage,
    this.avatarEmoji,
  });

  UserProfile copyWith({
    String? name,
    String? email,
    String? bio,
    Uint8List? profileImage,
    String? avatarEmoji,
    bool clearImage = false,
  }) {
    return UserProfile(
      name: name ?? this.name,
      email: email ?? this.email,
      bio: bio ?? this.bio,
      profileImage: clearImage ? null : (profileImage ?? this.profileImage),
      avatarEmoji: avatarEmoji ?? this.avatarEmoji,
    );
  }
}

class UserProfileNotifier extends StateNotifier<UserProfile> {
  UserProfileNotifier()
      : super(UserProfile(
          name: 'João',
          email: 'joao@serenidadeia.com',
          bio: 'Buscando paz interior e equilíbrio 🧘',
          avatarEmoji: '🧘',
        ));

  void updateName(String name) {
    state = state.copyWith(name: name);
  }

  void updateEmail(String email) {
    state = state.copyWith(email: email);
  }

  void updateBio(String bio) {
    state = state.copyWith(bio: bio);
  }

  void updateProfileImage(Uint8List? image) {
    state = state.copyWith(profileImage: image, clearImage: image == null);
  }

  void updateAvatarEmoji(String emoji) {
    state = state.copyWith(avatarEmoji: emoji);
  }

  void clearProfileImage() {
    state = state.copyWith(clearImage: true);
  }
}

final userProfileProvider =
    StateNotifierProvider<UserProfileNotifier, UserProfile>(
  (ref) => UserProfileNotifier(),
);
