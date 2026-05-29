import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'focus_timer_model.dart';
import 'screens/focus_bomb_home.dart';

class FocusBombApp extends StatelessWidget {
  const FocusBombApp({
    super.key,
    this.focusDuration = const Duration(minutes: 25),
    this.testDuration = const Duration(minutes: 1),
    this.restDuration = const Duration(minutes: 5),
    this.testRestDuration = const Duration(minutes: 1),
    this.now,
  });

  final Duration focusDuration;
  final Duration testDuration;
  final Duration restDuration;
  final Duration testRestDuration;
  final DateTime Function()? now;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => FocusTimerModel(
        focusDuration: focusDuration,
        testDuration: testDuration,
        restDuration: restDuration,
        testRestDuration: testRestDuration,
        now: now,
      ),
      child: MaterialApp(
        title: 'Focus Bomb',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF2F6F5E),
            primary: const Color(0xFF2F6F5E),
            secondary: const Color(0xFFD9953D),
          ),
          scaffoldBackgroundColor: const Color(0xFFF7F3EA),
          useMaterial3: true,
        ),
        home: const FocusBombHome(),
      ),
    );
  }
}
