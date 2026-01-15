class ChatContact {
  final String address;
  final String name;
  final String colorHex;
  final DateTime? lastSeen;
  final String? lastMessage;
  final DateTime? lastMessageTime;

  ChatContact({
    required this.address,
    required this.name,
    required this.colorHex,
    this.lastSeen,
    this.lastMessage,
    this.lastMessageTime,
  });

  String get displayName => name.isEmpty ? 'Unknown Device' : name;

  ChatContact copyWith({
    String? address,
    String? name,
    String? colorHex,
    DateTime? lastSeen,
    String? lastMessage,
    DateTime? lastMessageTime,
  }) {
    return ChatContact(
      address: address ?? this.address,
      name: name ?? this.name,
      colorHex: colorHex ?? this.colorHex,
      lastSeen: lastSeen ?? this.lastSeen,
      lastMessage: lastMessage ?? this.lastMessage,
      lastMessageTime: lastMessageTime ?? this.lastMessageTime,
    );
  }

  Map<String, dynamic> toJson() => {
    'address': address,
    'name': name,
    'colorHex': colorHex,
    'lastSeen': lastSeen?.toIso8601String(),
    'lastMessage': lastMessage,
    'lastMessageTime': lastMessageTime?.toIso8601String(),
  };

  factory ChatContact.fromJson(Map<String, dynamic> json) => ChatContact(
    address: json['address'] as String,
    name: json['name'] as String,
    colorHex: json['colorHex'] as String,
    lastSeen: json['lastSeen'] != null 
        ? DateTime.parse(json['lastSeen'] as String) 
        : null,
    lastMessage: json['lastMessage'] as String?,
    lastMessageTime: json['lastMessageTime'] != null
        ? DateTime.parse(json['lastMessageTime'] as String)
        : null,
  );
}
