import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gp2xx/src2/presentation/pages/about.dart';
import 'package:gp2xx/src2/presentation/pages/edit/edit.dart';
import 'package:gp2xx/src2/presentation/pages/home.dart';

void main() {
  runApp(ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Midi Demo',
      darkTheme: ThemeData.dark(),
      themeMode: ThemeMode.dark,
      home: MyHomePage(title: ''),
      routes: {
        '/aboutpage': (context) => AboutPage(),
        '/editpage': (context) => EditPage(),
      },
    );
  }
}
