import 'dart:typed_data';

import 'package:flutter_midi_command/flutter_midi_command.dart';

abstract class MidiRepository {

  /// Connect device
  //void connectDevice(String deviceId);
  void connectDevice(MidiDevice device);

  // Get currently connected device
  /// Returns null if no device is connected
  MidiDevice? get currentDevice;

  // Get scaned/detected devices devices (we can filter them)
  /// Returns a list of detected/scaned devices
  Future<List<MidiDevice>> getDevices();

  // 
  /// Useful to watch changes in the detected devices
  Stream<void> deviceChanges();

  /// Useful to watch changes in the bluetooth state
  Stream<BluetoothState> bleStateChanges();

  /// Initialize bluetooth
  void bleInitialize();

  /// Start bluetooth device scanning for some duration time
  void bleStartScan(Duration duration);

  /// Stop bluetooth device scanning
  void bleStopScan();
  
  /// Send midi message
  void sendMessage(Uint8List message);

  /// Useful to receive midi messages so we can parse them
  Stream<MidiPacket> receiveMessage();
  
}