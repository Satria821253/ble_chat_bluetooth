import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;
  StorageService._internal();

  SharedPreferences? _prefs;

  Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  // ========================================
  // ONBOARDING
  // ========================================
  Future<bool> isOnboardingComplete() async {
    await init();
    return _prefs?.getBool('onboarding_complete') ?? false;
  }

  Future<void> setOnboardingComplete(bool value) async {
    await init();
    await _prefs?.setBool('onboarding_complete', value);
  }

  // ========================================
  // DEVICE NAME
  // ========================================
  Future<String> getDeviceName() async {
    await init();
    return _prefs?.getString('device_name') ?? 'Unknown Device';
  }

  Future<void> saveDeviceName(String name) async {
    await init();
    await _prefs?.setString('device_name', name);
  }

  // ========================================
  // USER PROFILE
  // ========================================
  Future<Map<String, dynamic>> loadUserProfile() async {
    await init();
    final name = _prefs?.getString('user_name');
    final colorHex = _prefs?.getString('user_color');
    final photoPath = _prefs?.getString('user_photo');

    return {
      'name': name,
      'colorHex': colorHex,
      'photoPath': photoPath,
    };
  }

  Future<void> saveUserProfile(
    String name,
    String colorHex,
    String? photoPath,
  ) async {
    await init();
    await _prefs?.setString('user_name', name);
    await _prefs?.setString('user_color', colorHex);
    if (photoPath != null) {
      await _prefs?.setString('user_photo', photoPath);
    } else {
      await _prefs?.remove('user_photo');
    }
  }

  // ========================================
  // THEME MODE
  // ========================================
  Future<String> getThemeMode() async {
    await init();
    return _prefs?.getString('theme_mode') ?? 'dark';
  }

  Future<void> saveThemeMode(String mode) async {
    await init();
    await _prefs?.setString('theme_mode', mode);
  }

  // ========================================
  // CHATS
  // ========================================
  Future<bool> saveChats(Map<String, dynamic> chats) async {
    return await saveJson('chats', chats);
  }

  Map<String, dynamic>? getChats() {
    return getJson('chats');
  }

  Future<void> clearAllChats() async {
    await init();
    await _prefs?.remove('chats');
    await _prefs?.remove('contacts');
    await _prefs?.remove('groups');
  }

  // ========================================
  // GENERIC METHODS
  // ========================================
  Future<bool> saveString(String key, String value) async {
    await init();
    return await _prefs!.setString(key, value);
  }

  String? getString(String key) {
    return _prefs?.getString(key);
  }

  Future<bool> saveJson(String key, Map<String, dynamic> data) async {
    final jsonString = jsonEncode(data);
    return await saveString(key, jsonString);
  }

  Map<String, dynamic>? getJson(String key) {
    final jsonString = getString(key);
    if (jsonString == null) return null;
    
    try {
      return jsonDecode(jsonString) as Map<String, dynamic>;
    } catch (e) {
      print('Error parsing JSON for key $key: $e');
      return null;
    }
  }

  Future<bool> remove(String key) async {
    await init();
    return await _prefs!.remove(key);
  }

  Future<bool> clear() async {
    await init();
    return await _prefs!.clear();
  }
}