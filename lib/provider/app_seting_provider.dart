import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/storage_service.dart';
import 'user_profile_provider.dart';

// App Settings State
class AppSettings {
  final ThemeMode themeMode;

  AppSettings({
    required this.themeMode,
  });

  AppSettings copyWith({
    ThemeMode? themeMode,
  }) {
    return AppSettings(
      themeMode: themeMode ?? this.themeMode,
    );
  }
}

// App Settings Notifier
class AppSettingsNotifier extends StateNotifier<AppSettings> {
  final StorageService _storage;

  AppSettingsNotifier(this._storage)
      : super(AppSettings(themeMode: ThemeMode.dark)) {
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final themeModeStr = await _storage.getThemeMode();
    final themeMode = _parseThemeMode(themeModeStr);
    state = state.copyWith(themeMode: themeMode);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    final modeStr = _themeModeToString(mode);
    await _storage.saveThemeMode(modeStr);
    state = state.copyWith(themeMode: mode);
  }

  ThemeMode _parseThemeMode(String mode) {
    switch (mode) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  String _themeModeToString(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.light:
        return 'light';
      case ThemeMode.dark:
        return 'dark';
      case ThemeMode.system:
        return 'system';
    }
  }
}

// App Settings Provider
final appSettingsProvider =
    StateNotifierProvider<AppSettingsNotifier, AppSettings>((ref) {
  final storage = ref.watch(storageServiceProvider);
  return AppSettingsNotifier(storage);
});