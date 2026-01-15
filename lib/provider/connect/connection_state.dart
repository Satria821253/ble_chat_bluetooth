import 'package:bluetooth_chat_sederhana/models/chat_contact.dart';

class ConnectionState {
  final bool isConnected;
  final bool isConnecting;
  final ChatContact? contact;
  final String? error;

  ConnectionState({
    this.isConnected = false,
    this.isConnecting = false,
    this.contact,
    this.error,
  });

  ConnectionState copyWith({
    bool? isConnected,
    bool? isConnecting,
    ChatContact? contact,
    String? error,
  }) {
    return ConnectionState(
      isConnected: isConnected ?? this.isConnected,
      isConnecting: isConnecting ?? this.isConnecting,
      contact: contact ?? this.contact,
      error: error,
    );
  }
}
