// ========================================
// untils/constants.dart
// ========================================
class AppConstants {
  // User defaults
  static const String defaultName = 'User';
  static const String defaultColorHex = '#2196F3';

  // Limits
  static const int maxNameLength = 25;
  static const int maxGroupNameLength = 25;
  static const int maxMessageLength = 500;
  static const int maxMembersPerGroup = 10;

  // BLE Configuration
  static const int bleScanTimeout = 30; // seconds
  static const int bleConnectionTimeout = 10; // seconds
  static const int bleMtuSize = 512;

  // UI
  static const double avatarRadius = 28.0;
  static const double groupAvatarRadius = 30.0;
  static const double messageBubbleRadius = 16.0;
}
