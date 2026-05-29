import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const FocusBombApp());
}

enum FocusBombPhase {
  ready,
  focusing,
  focusComplete,
  defusing,
  defuseSuccess,
  resting,
  restComplete,
}

class FocusTimerModel extends ChangeNotifier {
  FocusTimerModel({
    this.focusDuration = const Duration(minutes: 25),
    this.testDuration = const Duration(minutes: 1),
    this.restDuration = const Duration(minutes: 5),
    DateTime Function()? now,
  }) : _now = now ?? DateTime.now {
    unawaited(_loadTodayDefuseCount());
  }

  final Duration focusDuration;
  final Duration testDuration;
  final Duration restDuration;
  final DateTime Function() _now;
  static const int _defusePanelCount = 3;
  static const String _storageDateKey = 'focus_bomb_today_date';
  static const String _storageCountKey = 'focus_bomb_today_count';

  FocusBombPhase _phase = FocusBombPhase.ready;
  Duration _remaining = Duration.zero;
  int _defuseStep = 0;
  int _todayDefuseCount = 0;
  DateTime? _endsAt;
  FocusBombPhase _timerCompletePhase = FocusBombPhase.focusComplete;
  Timer? _timer;
  bool _isDisposed = false;

  FocusBombPhase get phase => _phase;
  String get remainingLabel => _formatDuration(_remaining);
  int get defuseStep => _defuseStep + 1;
  String get defuseProgressLabel => '$defuseStep / $_defusePanelCount 단계';
  int get todayDefuseCount => _todayDefuseCount;
  String get todayDefuseCountLabel => '오늘 해체 $_todayDefuseCount개';

  void startFocus() {
    _start(
      focusDuration,
      activePhase: FocusBombPhase.focusing,
      completePhase: FocusBombPhase.focusComplete,
    );
  }

  void startTest() {
    _start(
      testDuration,
      activePhase: FocusBombPhase.focusing,
      completePhase: FocusBombPhase.focusComplete,
    );
  }

  void stop() {
    _timer?.cancel();
    _timer = null;
    _endsAt = null;
    _remaining = Duration.zero;
    _defuseStep = 0;
    _timerCompletePhase = FocusBombPhase.focusComplete;
    _phase = FocusBombPhase.ready;
    notifyListeners();
  }

  void startDefuse() {
    _defuseStep = 0;
    _phase = FocusBombPhase.defusing;
    notifyListeners();
  }

  void tapDefusePanel(int panelNumber) {
    if (_phase != FocusBombPhase.defusing) {
      return;
    }

    final expectedPanel = _defuseStep + 1;
    if (panelNumber != expectedPanel) {
      _defuseStep = 0;
      notifyListeners();
      return;
    }

    if (_defuseStep == _defusePanelCount - 1) {
      _defuseStep = 0;
      _todayDefuseCount += 1;
      _phase = FocusBombPhase.defuseSuccess;
      unawaited(_saveTodayDefuseCount());
      notifyListeners();
      return;
    }

    _defuseStep += 1;
    notifyListeners();
  }

  void startRest() {
    _start(
      restDuration,
      activePhase: FocusBombPhase.resting,
      completePhase: FocusBombPhase.restComplete,
    );
  }

  void _start(
    Duration duration, {
    required FocusBombPhase activePhase,
    required FocusBombPhase completePhase,
  }) {
    _timer?.cancel();
    _phase = activePhase;
    _remaining = duration;
    _defuseStep = 0;
    _endsAt = _now().add(duration);
    _timerCompletePhase = completePhase;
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
      _phase = _timerCompletePhase;
      notifyListeners();
      return;
    }

    final roundedRemaining = _ceilToSeconds(remaining);
    if (roundedRemaining != _remaining) {
      _remaining = roundedRemaining;
      notifyListeners();
    }
  }

  Future<void> _loadTodayDefuseCount() async {
    final prefs = await SharedPreferences.getInstance();
    final storedDate = prefs.getString(_storageDateKey);
    final storedCount = prefs.getInt(_storageCountKey) ?? 0;

    _todayDefuseCount = storedDate == _dateKey(_now()) ? storedCount : 0;
    if (!_isDisposed) {
      notifyListeners();
    }
  }

  Future<void> _saveTodayDefuseCount() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_storageDateKey, _dateKey(_now()));
    await prefs.setInt(_storageCountKey, _todayDefuseCount);
  }

  static String _dateKey(DateTime date) {
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');
    return '${date.year}-$month-$day';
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
    _isDisposed = true;
    _timer?.cancel();
    super.dispose();
  }
}

class FocusBombApp extends StatelessWidget {
  const FocusBombApp({
    super.key,
    this.focusDuration = const Duration(minutes: 25),
    this.testDuration = const Duration(minutes: 1),
    this.restDuration = const Duration(minutes: 5),
    this.now,
  });

  final Duration focusDuration;
  final Duration testDuration;
  final Duration restDuration;
  final DateTime Function()? now;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => FocusTimerModel(
        focusDuration: focusDuration,
        testDuration: testDuration,
        restDuration: restDuration,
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
                    FocusBombPhase.defusing => const _DefuseView(),
                    FocusBombPhase.defuseSuccess => const _DefuseSuccessView(),
                    FocusBombPhase.resting => const _RestView(),
                    FocusBombPhase.restComplete => const _RestCompleteView(),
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
    final timer = context.watch<FocusTimerModel>();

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
        const SizedBox(height: 12),
        Text(
          timer.todayDefuseCountLabel,
          textAlign: TextAlign.center,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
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
    final timer = context.read<FocusTimerModel>();

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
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
        const SizedBox(height: 32),
        FilledButton.icon(
          onPressed: timer.startDefuse,
          icon: const Icon(Icons.tune),
          label: const Text('해체 시작'),
        ),
      ],
    );
  }
}

class _DefuseView extends StatelessWidget {
  const _DefuseView();

  @override
  Widget build(BuildContext context) {
    final timer = context.watch<FocusTimerModel>();

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Icon(Icons.dashboard_customize_outlined, size: 56),
        const SizedBox(height: 16),
        Text(
          '해체 미션',
          textAlign: TextAlign.center,
          style: Theme.of(
            context,
          ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 12),
        Text(
          timer.defuseProgressLabel,
          textAlign: TextAlign.center,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 32),
        for (final panelNumber in [1, 2, 3]) ...[
          _buildPanelButton(context, timer, panelNumber),
          if (panelNumber != 3) const SizedBox(height: 12),
        ],
      ],
    );
  }

  Widget _buildPanelButton(
    BuildContext context,
    FocusTimerModel timer,
    int panelNumber,
  ) {
    final label = '패널 $panelNumber';

    void onPressed() {
      timer.tapDefusePanel(panelNumber);
    }

    if (timer.defuseStep == panelNumber) {
      return FilledButton.icon(
        onPressed: onPressed,
        icon: const Icon(Icons.radio_button_checked),
        label: Text(label),
      );
    }

    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: const Icon(Icons.radio_button_unchecked),
      label: Text(label),
    );
  }
}

class _DefuseSuccessView extends StatelessWidget {
  const _DefuseSuccessView();

  @override
  Widget build(BuildContext context) {
    final timer = context.watch<FocusTimerModel>();

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Icon(
          Icons.verified_outlined,
          size: 64,
          color: Theme.of(context).colorScheme.primary,
        ),
        const SizedBox(height: 16),
        Text(
          '해체 성공',
          textAlign: TextAlign.center,
          style: Theme.of(
            context,
          ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 12),
        Text(
          timer.todayDefuseCountLabel,
          textAlign: TextAlign.center,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 32),
        FilledButton.icon(
          onPressed: timer.startRest,
          icon: const Icon(Icons.coffee_outlined),
          label: const Text('휴식 시작'),
        ),
      ],
    );
  }
}

class _RestView extends StatelessWidget {
  const _RestView();

  @override
  Widget build(BuildContext context) {
    final timer = context.watch<FocusTimerModel>();

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Icon(
          Icons.self_improvement,
          size: 64,
          color: Theme.of(context).colorScheme.primary,
        ),
        const SizedBox(height: 16),
        Text(
          '휴식 중',
          textAlign: TextAlign.center,
          style: Theme.of(
            context,
          ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w700),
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
      ],
    );
  }
}

class _RestCompleteView extends StatelessWidget {
  const _RestCompleteView();

  @override
  Widget build(BuildContext context) {
    final timer = context.watch<FocusTimerModel>();

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Icon(
          Icons.flag_outlined,
          size: 64,
          color: Theme.of(context).colorScheme.primary,
        ),
        const SizedBox(height: 16),
        Text(
          '휴식 완료',
          textAlign: TextAlign.center,
          style: Theme.of(
            context,
          ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 12),
        Text(
          timer.todayDefuseCountLabel,
          textAlign: TextAlign.center,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 32),
        FilledButton.icon(
          onPressed: timer.startFocus,
          icon: const Icon(Icons.play_arrow),
          label: const Text('다음 집중 시작'),
        ),
      ],
    );
  }
}
