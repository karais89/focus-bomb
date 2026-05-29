import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const FocusBombApp());
}

enum FocusBombPhase { ready, focusing, focusComplete }

class FocusTimerModel extends ChangeNotifier {
  FocusTimerModel({
    this.focusDuration = const Duration(minutes: 25),
    this.testDuration = const Duration(minutes: 1),
    DateTime Function()? now,
  }) : _now = now ?? DateTime.now;

  final Duration focusDuration;
  final Duration testDuration;
  final DateTime Function() _now;

  FocusBombPhase _phase = FocusBombPhase.ready;
  Duration _remaining = Duration.zero;
  DateTime? _endsAt;
  Timer? _timer;

  FocusBombPhase get phase => _phase;
  String get remainingLabel => _formatDuration(_remaining);

  void startFocus() {
    _start(focusDuration);
  }

  void startTest() {
    _start(testDuration);
  }

  void stop() {
    _timer?.cancel();
    _timer = null;
    _endsAt = null;
    _remaining = Duration.zero;
    _phase = FocusBombPhase.ready;
    notifyListeners();
  }

  void _start(Duration duration) {
    _timer?.cancel();
    _phase = FocusBombPhase.focusing;
    _remaining = duration;
    _endsAt = _now().add(duration);
    _timer = Timer.periodic(
      const Duration(milliseconds: 200),
      (_) => _updateRemaining(),
    );
    notifyListeners();
  }

  void _updateRemaining() {
    final endsAt = _endsAt;
    if (endsAt == null) {
      return;
    }

    final remaining = endsAt.difference(_now());
    if (remaining <= Duration.zero) {
      _timer?.cancel();
      _timer = null;
      _endsAt = null;
      _remaining = Duration.zero;
      _phase = FocusBombPhase.focusComplete;
      notifyListeners();
      return;
    }

    final roundedRemaining = _ceilToSeconds(remaining);
    if (roundedRemaining != _remaining) {
      _remaining = roundedRemaining;
      notifyListeners();
    }
  }

  static Duration _ceilToSeconds(Duration duration) {
    final milliseconds = duration.inMilliseconds;
    if (milliseconds <= 0) {
      return Duration.zero;
    }
    return Duration(seconds: (milliseconds + 999) ~/ 1000);
  }

  static String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}

class FocusBombApp extends StatelessWidget {
  const FocusBombApp({
    super.key,
    this.focusDuration = const Duration(minutes: 25),
    this.testDuration = const Duration(minutes: 1),
    this.now,
  });

  final Duration focusDuration;
  final Duration testDuration;
  final DateTime Function()? now;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => FocusTimerModel(
        focusDuration: focusDuration,
        testDuration: testDuration,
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

class FocusBombHome extends StatelessWidget {
  const FocusBombHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Consumer<FocusTimerModel>(
                builder: (context, timer, child) {
                  return switch (timer.phase) {
                    FocusBombPhase.ready => const _StartView(),
                    FocusBombPhase.focusing => const _FocusView(),
                    FocusBombPhase.focusComplete => const _CompleteView(),
                  };
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _StartView extends StatelessWidget {
  const _StartView();

  @override
  Widget build(BuildContext context) {
    final timer = context.read<FocusTimerModel>();

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Icon(Icons.timer_outlined, size: 56, color: Color(0xFF2F6F5E)),
        const SizedBox(height: 16),
        Text(
          'Focus Bomb',
          textAlign: TextAlign.center,
          style: Theme.of(
            context,
          ).textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 32),
        FilledButton.icon(
          onPressed: timer.startFocus,
          icon: const Icon(Icons.play_arrow),
          label: const Text('25분 집중 시작'),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: timer.startTest,
          icon: const Icon(Icons.speed),
          label: const Text('1분 테스트 시작'),
        ),
      ],
    );
  }
}

class _FocusView extends StatelessWidget {
  const _FocusView();

  @override
  Widget build(BuildContext context) {
    final timer = context.watch<FocusTimerModel>();

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          '집중 중',
          textAlign: TextAlign.center,
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 16),
        Text(
          timer.remainingLabel,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.displayLarge?.copyWith(
            color: const Color(0xFF20352F),
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 32),
        OutlinedButton.icon(
          onPressed: timer.stop,
          icon: const Icon(Icons.stop),
          label: const Text('중단'),
        ),
      ],
    );
  }
}

class _CompleteView extends StatelessWidget {
  const _CompleteView();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.check_circle_outline,
          size: 64,
          color: Theme.of(context).colorScheme.primary,
        ),
        const SizedBox(height: 16),
        Text(
          '집중 완료',
          textAlign: TextAlign.center,
          style: Theme.of(
            context,
          ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
      ],
    );
  }
}
