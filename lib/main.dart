import 'package:flutter/material.dart';

void main() {
  runApp(const FocusBombApp());
}

class FocusBombApp extends StatelessWidget {
  const FocusBombApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Focus Bomb',
      home: Scaffold(
        body: Center(
          child: Text(
            'Focus Bomb',
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.w700),
          ),
        ),
      ),
    );
  }
}
