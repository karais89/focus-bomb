import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
    this.testRestDuration = const Duration(minutes: 1),
    DateTime Function()? now,
  }) : _now = now ?? DateTime.now {
    unawaited(_loadTodayDefuseCount());
  }

  final Duration focusDuration;
  final Duration testDuration;
  final Duration restDuration;
  final Duration testRestDuration;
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
    _startRest(restDuration);
  }

  void startTestRest() {
    _startRest(testRestDuration);
  }

  void _startRest(Duration duration) {
    _start(
      duration,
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
