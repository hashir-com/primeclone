import 'package:flutter/material.dart';
import 'package:primeclone/splash.dart';

void main() {
  runApp(const PrimeVideoApp());
}

class PrimeVideoApp extends StatelessWidget {
  const PrimeVideoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Prime Video Clone',
      theme: ThemeData.dark(),
      debugShowCheckedModeBanner: false,
      home: const Splash(),
    );
  }
}
