import 'dart:async';
import 'package:bluetooth_chat_sederhana/models/chat_massage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bluetooth_chat_sederhana/services/bluetooth_service.dart';
import 'chat_state.dart';
import 'package:uuid/uuid.dart';

class ChatNotifier extends StateNotifier<ChatState> {
  ChatNotifier(this._bluetooth) : super(ChatState()) {
    _listenIncoming();
  }

  final BluetoothService _bluetooth;
  final _uuid = const Uuid();

  StreamSubscription<Message>? _subscription;

  // =======================
  // LISTEN TO MESSAGE FROM BLUETOOTH
  // =======================
  void _listenIncoming() {
    _subscription = _bluetooth.onMessageReceived.listen((msg) {
      _addMessage(msg);
    });
  }

  // =======================
  // ADD TO STATE
  // =======================
  void _addMessage(Message msg) {
    final updated = [...state.messages, msg];
    state = state.copyWith(messages: updated);
  }

  // =======================
  // SEND MESSAGE
  // =======================
  Future<void> sendMessage(String text) async {
    final message = Message(
      id: _uuid.v4(),
      text: text,
      isSentByMe: true,
      timestamp: DateTime.now(),
      isDelivered: false,
      isRead: false,
    );

    // tampilkan langsung ke UI
    _addMessage(message);

    // kirim ke device lain
    await _bluetooth.sendMessage(message);
  }

  // =======================
  // CLEAR CHAT
  // =======================
  void clear() {
    state = ChatState(messages: []);
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}
