import 'package:bluetooth_chat_sederhana/provider/connect/connection_notifer.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bluetooth_chat_sederhana/services/bluetooth_service.dart';
import 'connection_state.dart';

final connectionProvider =
    StateNotifierProvider<ConnectionNotifier, ConnectionState>((ref) {
  final bluetooth = BluetoothService.instance;
  return ConnectionNotifier(bluetooth);
});
