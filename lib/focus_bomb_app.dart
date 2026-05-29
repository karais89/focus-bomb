import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'focus_bomb_style.dart';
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
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: FocusBombPalette.primary,
            primary: FocusBombPalette.primary,
            secondary: FocusBombPalette.accent,
            surface: FocusBombPalette.surface,
            onSurface: FocusBombPalette.ink,
          ),
          scaffoldBackgroundColor: FocusBombPalette.background,
          filledButtonTheme: FilledButtonThemeData(
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(52),
              textStyle: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
          outlinedButtonTheme: OutlinedButtonThemeData(
            style: OutlinedButton.styleFrom(
              foregroundColor: FocusBombPalette.primaryDark,
              minimumSize: const Size.fromHeight(52),
              side: const BorderSide(color: FocusBombPalette.outline),
              textStyle: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
          useMaterial3: true,
        ),
        home: const FocusBombHome(),
      ),
    );
  }
}
