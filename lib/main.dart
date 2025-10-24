import 'package:flutter/material.dart';
import 'package:gp2xx/screens/about.dart';
import 'package:gp2xx/screens/edit/edit.dart';
import 'package:gp2xx/screens/home.dart';

void main() {


  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      // theme: ThemeData(
      //   brightness: Brightness.dark,
      // ),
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
