
import 'dart:typed_data';

import 'package:flutter_midi_command/flutter_midi_command.dart';
import 'package:gp2xx/src2/data/repositories/midi_repository.dart';

class MidiRepositoryImpl extends MidiRepository {

  MidiRepositoryImpl({
    required this.midiCommand,
  });

  final MidiCommand midiCommand;
  MidiDevice? device;

  @override
  void bleInitialize() async {
    // Initialize bluetooth
    await midiCommand.startBluetoothCentral()
    .catchError((err) {
      print('Error Initializing Bluetooth $err');
    });

    // Wait for bluetooth to initialize
    await midiCommand.waitUntilBluetoothIsInitialized()
    .timeout(const Duration(seconds: 5), onTimeout: () {
      print('Error Failed to Initialize Bluetooth');
    });
  }

  @override
  void bleStartScan(Duration duration) async {
    await midiCommand.startScanningForBluetoothDevices()
        .timeout(
          const Duration(seconds: 10),
          onTimeout: () {
            print('Scanned for 10 seconds, stopping scanning');
            bleStopScan();
          },
        )
        .catchError((err) {
          print('Error while starting scanning bluetooth $err');
        });
  }

  @override
  Stream<BluetoothState> bleStateChanges() {
    return midiCommand.onBluetoothStateChanged;
  }

  @override
  void bleStopScan() {
    midiCommand.stopScanningForBluetoothDevices();
  }

  @override
  // MidiDevice? get currentDevice => throw UnimplementedError();
  MidiDevice? get currentDevice => device;

  @override
  Stream<String> deviceChanges() {
    final stream = midiCommand.onMidiSetupChanged;
    if (stream == null) return Stream.empty();

    return stream;
  }

  @override
  Future<List<MidiDevice>> getDevices() async {
    final devices = await midiCommand.devices;
    if (devices == null) {
      return List.empty();
    }

    print("Found devices");
    for(MidiDevice device in devices) {
      print("${device.name} - ${device.id}");
    }
    return devices;
  }

  @override
  Stream<MidiPacket> receiveMessage() {
    final stream = midiCommand.onMidiDataReceived;
    if (stream == null) return Stream.empty();

    // Should I parse it in here and return a stream of commands?
    return stream;
  }

  @override
  void sendMessage(Uint8List message) {
    if (currentDevice == null) return;

    // _midiCommand.sendData(message, deviceId: currentDevice!.id);
    // Ensure data is only sent when there is a device connected
    midiCommand.sendData(message);
  }
  
  @override
  void connectDevice(MidiDevice device) async {
    await midiCommand.connectToDevice(device);
    this.device = device;
  }
}