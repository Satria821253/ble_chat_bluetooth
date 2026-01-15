import 'package:bluetooth_chat_sederhana/provider/chat_notifer.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bluetooth_chat_sederhana/services/bluetooth_service.dart';
import 'chat_state.dart';

final chatProvider =
    StateNotifierProvider<ChatNotifier, ChatState>((ref) {
  final ble = BluetoothService.instance;
  return ChatNotifier(ble);
});
