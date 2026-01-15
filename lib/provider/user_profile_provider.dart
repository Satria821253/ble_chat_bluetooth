import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/user_profile.dart';
import '../services/storage_service.dart';

// Storage Service Provider
final storageServiceProvider = Provider<StorageService>((ref) {
  return StorageService();
});

// User Profile Notifier
class UserProfileNotifier extends StateNotifier<UserProfile> {
  final StorageService _storage;

  UserProfileNotifier(this._storage)
      : super(
          UserProfile(
            name: 'User',
            colorHex: '#2196F3',
            photoPath: null,
          ),
        ) {
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final data = await _storage.loadUserProfile();
    state = UserProfile(
      name: data['name'] ?? 'User',
      colorHex: data['colorHex'] ?? '#2196F3',
      photoPath: data['photoPath'],
    );
  }

  Future<void> updateName(String name) async {
    await _storage.saveUserProfile(name, state.colorHex, state.photoPath);
    state = state.copyWith(name: name);
  }

  Future<void> updateColor(String colorHex) async {
    await _storage.saveUserProfile(state.name, colorHex, state.photoPath);
    state = state.copyWith(colorHex: colorHex);
  }

  Future<void> updatePhoto(String? path) async {
    await _storage.saveUserProfile(state.name, state.colorHex, path);
    state = state.copyWith(photoPath: path);
  }

  Future<void> updateProfile({
    required String name,
    required String colorHex,
    String? photoPath,
  }) async {
    await _storage.saveUserProfile(
      name,
      colorHex,
      photoPath ?? state.photoPath,
    );

    state = UserProfile(
      name: name,
      colorHex: colorHex,
      photoPath: photoPath ?? state.photoPath,
    );
  }
}

// User Profile Provider
final userProfileProvider =
    StateNotifierProvider<UserProfileNotifier, UserProfile>((ref) {
  final storage = ref.watch(storageServiceProvider);
  return UserProfileNotifier(storage);
});
