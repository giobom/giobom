import 'dart:async';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'bluetooth_manager.dart';

class FlutterBlueManager implements BluetoothManager {
  BluetoothDevice? device;
  final StreamController<String> _responseStream = StreamController.broadcast();

  @override
  Stream<String> get responses => _responseStream.stream;

  @override
  Future<void> connectToDevice(String deviceId) async {
    final flutterBlue = FlutterBluePlus.instance;

    // Scan para encontrar o dispositivo
    BluetoothDevice? target;
    await flutterBlue.startScan(timeout: const Duration(seconds: 4));
    await for (var scan in flutterBlue.scanResults) {
      for (var r in scan) {
        if (r.device.id.id == deviceId) {
          target = r.device;
          break;
        }
      }
    }
    flutterBlue.stopScan();

    if (target == null) {
      throw Exception("Dispositivo não encontrado");
    }

    device = target;

    await device!.connect(autoConnect: false);

    // Aqui você deve descobrir serviços e características GATT
    // Isso varia dependendo do tipo de ELM327 (BLE vs Clássico).
    // Para BLE:
    //  - service UUID pode ser: 0xFFF0
    //  - characteristic UUID: 0xFFF1 (read), 0xFFF2 (write)
  }

  @override
  Future<void> disconnect() async {
    await device?.disconnect();
  }

  @override
  Future<void> send(String command) async {
    if (device == null) return;

    final data = (command + "\r").codeUnits;

    // ⚠ Aqui ainda vamos configurar a characteristic WRITE real
    // que depende do seu tipo de ELM327 BLE.
  }
}
