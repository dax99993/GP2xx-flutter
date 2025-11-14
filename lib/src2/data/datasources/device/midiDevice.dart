import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_midi_command/flutter_midi_command.dart';

class Mididevice {
  Mididevice() {
    _setupSubscription = _midiCommand.onMidiSetupChanged?.listen((data) async {
      print("setup changed $data");
    });
  }

  StreamSubscription<String>? _setupSubscription;

  final MidiCommand _midiCommand = MidiCommand();


  setup() {
    _setupSubscription = _midiCommand.onMidiSetupChanged?.listen((data) async {
      print("setup changed $data");
    });
  }
  
  devices() async {
    final devices = await _midiCommand.devices;

    if (devices == null) return;

    for (final dev in devices!) {
      print('ID ${dev.id}, Name ${dev.name}');
      if (dev.name.contains("GP-200")) {
        print("GP-200 Found");
      }
    }

  }

  @override
  void dispose() {
    _setupSubscription?.cancel();
    // _bluetoothStateSubscription?.cancel();
  }
}