

import 'package:bluetooth_chat_sederhana/models/chat_massage.dart';

class ChatState {
  final List<Message> messages;

  ChatState({this.messages = const []});

  ChatState copyWith({
    List<Message>? messages,
  }) {
    return ChatState(
      messages: messages ?? this.messages,
    );
  }
}
