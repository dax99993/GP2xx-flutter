
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_midi_command/flutter_midi_command.dart';
import 'package:gp2xx/widgets/appbar/home_appbar.dart';
import 'package:gp2xx/widgets/banners/connect_banner.dart';
import 'package:gp2xx/widgets/navbar/home_navbar.dart';
import 'package:gp2xx/widgets/navbar/navbar.dart';

class MyHomePage extends StatefulWidget {
  MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  late final StreamSubscription<String>? _setupSubscription;
  final _midiCommand = MidiCommand();
  bool _didAskForBluetoothPermissions = false;

@override
  void initState() {
    super.initState();

    // _setupSubscription = widget._midiCommand.onMidiSetupChanged?.listen((data) async {
    //   if (kDebugMode) {
    //     print("setup changed $data");
    //   }
    //   setState(() {});
    // });

  }

  @override
  void dispose() {
    super.dispose();

    _setupSubscription?.cancel();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: HomePageBar(),
      body: Center(
        child: Column(
         mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            ConnectBanner(),
            ElevatedButton(
              onPressed: () {
                // print(widget._midiCommand.devices);
              },
              child: Text("Get midi devices"))
          ],
        ),
      ),
      bottomNavigationBar: HomeNavBar(),
      );
  }
}
