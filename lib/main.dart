import 'package:flutter/material.dart';
import 'package:tictactoe_game/pages/intro_page.dart';
import 'package:tictactoe_game/web/web_layout.dart';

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
      home: WebLayout(child: const IntroPage()),
    );
  }
}