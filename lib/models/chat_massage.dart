class Message {
  final String id;
  final String text;
  final bool isSentByMe;
  final DateTime timestamp;
  final bool isDelivered;
  final bool isRead;

  Message({
    required this.id,
    required this.text,
    required this.isSentByMe,
    required this.timestamp,
    this.isDelivered = false,
    this.isRead = false,
  });

  Message copyWith({
    String? id,
    String? text,
    bool? isSentByMe,
    DateTime? timestamp,
    bool? isDelivered,
    bool? isRead,
  }) {
    return Message(
      id: id ?? this.id,
      text: text ?? this.text,
      isSentByMe: isSentByMe ?? this.isSentByMe,
      timestamp: timestamp ?? this.timestamp,
      isDelivered: isDelivered ?? this.isDelivered,
      isRead: isRead ?? this.isRead,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'text': text,
    'isSentByMe': isSentByMe,
    'timestamp': timestamp.toIso8601String(),
    'isDelivered': isDelivered,
    'isRead': isRead,
  };

  factory Message.fromJson(Map<String, dynamic> json) => Message(
    id: json['id'] as String,
    text: json['text'] as String,
    isSentByMe: json['isSentByMe'] as bool,
    timestamp: DateTime.parse(json['timestamp'] as String),
    isDelivered: json['isDelivered'] as bool? ?? false,
    isRead: json['isRead'] as bool? ?? false,
  );
}

// ========================================
// models/user_profile.dart
// ========================================
class UserProfile {
  final String name;
  final String colorHex;
  final String? photoPath;

  UserProfile({
    required this.name,
    required this.colorHex,
    this.photoPath,
  });

  UserProfile copyWith({
    String? name,
    String? colorHex,
    String? photoPath,
  }) {
    return UserProfile(
      name: name ?? this.name,
      colorHex: colorHex ?? this.colorHex,
      photoPath: photoPath ?? this.photoPath,
    );
  }

  Map<String, dynamic> toJson() => {
    'name': name,
    'colorHex': colorHex,
    'photoPath': photoPath,
  };

  factory UserProfile.fromJson(Map<String, dynamic> json) => UserProfile(
    name: json['name'] as String,
    colorHex: json['colorHex'] as String,
    photoPath: json['photoPath'] as String?,
  );
}