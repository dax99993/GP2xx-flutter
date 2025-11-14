
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gp2xx/src2/core/providers/providers.dart';
import 'package:gp2xx/src2/presentation/widgets/appbar/home_appbar.dart';
import 'package:gp2xx/src2/presentation/widgets/banners/connect_banner.dart';
import 'package:gp2xx/src2/presentation/widgets/navbar/home_navbar.dart';

class MyHomePage extends ConsumerStatefulWidget {
  MyHomePage({super.key, required this.title});

  final String title;

  @override
  ConsumerState<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends ConsumerState<MyHomePage> {

@override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    // _midi.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final midiRepository = ref.watch(midiRepositoryProvider);

    return Scaffold(
      appBar: HomePageBar(),
      body: Center(
        child: Column(
         mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            ConnectBanner(),
            ElevatedButton(
              onPressed: () async {
                // print(widget._midiCommand.devices);
                // _midi.devices();
                await midiRepository.getDevices();
              },
              child: Text("Get midi devices"))
          ],
        ),
      ),
      bottomNavigationBar: HomeNavBar(),
      );
  }
}
