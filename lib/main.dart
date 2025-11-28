import 'package:connexchat/a.dart';
import 'package:connexchat/screen/intro_screen.dart';
import 'package:connexchat/utils/theme.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ConnexchatTheme.connextchatTheme(),
      home: IntroScreen(),
    );
  }
}