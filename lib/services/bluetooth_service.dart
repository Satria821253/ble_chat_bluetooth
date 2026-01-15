import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';
import 'package:bluetooth_chat_sederhana/models/chat_massage.dart';
import 'package:flutter_bluetooth_serial/flutter_bluetooth_serial.dart';


class BluetoothService {
  BluetoothService._();
  static final BluetoothService instance = BluetoothService._();

  final FlutterBluetoothSerial _bluetooth = FlutterBluetoothSerial.instance;

  BluetoothConnection? _connection;
  
  StreamSubscription<Uint8List>? _inputSubscription;

  // =============================
  // STREAM PESAN
  // =============================
  final _messageStream = StreamController<Message>.broadcast();
  Stream<Message> get onMessageReceived => _messageStream.stream;

  // =============================
  // STREAM STATUS KONEKSI
  // =============================
  final _connectionStateController = StreamController<bool>.broadcast();
  Stream<bool> get onConnectionChanged => _connectionStateController.stream;

  bool get isConnected =>
      _connection != null && _connection!.isConnected;

  // =====================================================
  // ENABLE BLUETOOTH
  // =====================================================
  Future<bool> enableBluetooth() async {
    final state = await _bluetooth.state;
    if (state == BluetoothState.STATE_OFF) {
      return await _bluetooth.requestEnable() ?? false;
    }
    return true;
  }

  // =====================================================
  // LIST PERANGKAT YANG SUDAH DI-PAIR
  // =====================================================
  Future<List<BluetoothDevice>> getBondedDevices() async {
    return await _bluetooth.getBondedDevices();
  }

  // =====================================================
  // CONNECT
  // =====================================================
 Future<bool> connect(String address) async {
  if (isConnected) {
    await disconnect();
  }

  try {
    _connection = await BluetoothConnection.toAddress(address);

    // Berhasil
    _connectionStateController.add(true);

    _inputSubscription = _connection!.input?.listen((Uint8List data) {
      final text = utf8.decode(data).trim();

      for (final line in text.split('\n')) {
        if (line.trim().isEmpty) continue;

        try {
          final jsonMsg = jsonDecode(line);
          final msg = Message.fromJson(jsonMsg);
          _messageStream.add(msg);
        } catch (_) {}
      }
    });

    // Jika koneksi tiba-tiba putus
    _inputSubscription!.onDone(() {
      _connectionStateController.add(false);
      _connection = null;
    });

    return true; // SUKSES CONNECT

  } catch (e) {
    _connectionStateController.add(false);
    return false; // GAGAL CONNECT
  }
}

  // =====================================================
  // SEND MESSAGE
  // =====================================================
  Future<void> sendMessage(Message msg) async {
    if (!isConnected) return;

    final encoded = utf8.encode("${jsonEncode(msg.toJson())}\n");

    _connection!.output.add(encoded);
    await _connection!.output.allSent;
  }

  // =====================================================
  // DISCONNECT
  // =====================================================
  Future<void> disconnect() async {
    await _inputSubscription?.cancel();
    await _connection?.close();
    _connection = null;

    _connectionStateController.add(false);
  }
}
