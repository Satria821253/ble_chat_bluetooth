import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bluetooth_chat_sederhana/models/chat_contact.dart';
import 'package:bluetooth_chat_sederhana/services/bluetooth_service.dart';
import 'connection_state.dart';

class ConnectionNotifier extends StateNotifier<ConnectionState> {
  ConnectionNotifier(this._bluetoothService) : super(ConnectionState()) {
    _listenConnectionEvents();
  }

  final BluetoothService _bluetoothService;

  StreamSubscription<bool>? _connStream;

  // ======================================================
  // LISTEN BLUETOOTH CONNECTION STREAM
  // ======================================================
  void _listenConnectionEvents() {
    _connStream = _bluetoothService.onConnectionChanged.listen((isConnected) {
      state = state.copyWith(isConnected: isConnected);

      if (!isConnected) {
        state = ConnectionState(isConnected: false);
      }
    });
  }

  // ======================================================
  // CONNECT TO DEVICE
  // ======================================================
  Future<void> connect(String address, String name) async {
    state = state.copyWith(isConnecting: true, error: null);

    final ok = await _bluetoothService.connect(address);

    if (!ok) {
      state = state.copyWith(
        isConnecting: false,
        error: "Failed to connect",
      );
      return;
    }

    // selesai connect
    state = state.copyWith(
      isConnected: true,
      isConnecting: false,
      contact: ChatContact(
        address: address,
        name: name,
        colorHex: "#4CAF50",
        lastSeen: DateTime.now(),
      ),
    );
  }

  // ======================================================
  // DISCONNECT
  // ======================================================
  Future<void> disconnect() async {
    await _bluetoothService.disconnect();
    state = ConnectionState(isConnected: false);
  }

  // ======================================================
  // RECONNECT
  // ======================================================
  Future<void> reconnect() async {
    if (state.contact == null) return;

    await connect(
      state.contact!.address,
      state.contact!.name,
    );
  }

  @override
  void dispose() {
    _connStream?.cancel();
    super.dispose();
  }
}
