
import 'package:flutter_midi_command/flutter_midi_command.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gp2xx/src2/data/repositories/midi_repository_impl.dart';

// MidiCommand Provider
final midiCommandProvider = Provider((ref) {
  return MidiCommand();
});

// Midi Repository
final midiRepositoryProvider = Provider((ref) {
  final midiCommand = ref.watch(midiCommandProvider);

  return MidiRepositoryImpl(midiCommand: midiCommand);
});