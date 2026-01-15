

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
        name: json['name'],
        colorHex: json['colorHex'],
        photoPath: json['photoPath'],
      );
}
