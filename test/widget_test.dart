import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:focusbomb/focus_bomb_app.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('shows the start screen', (WidgetTester tester) async {
    await tester.pumpWidget(const FocusBombApp());

    expect(find.text('Focus Bomb'), findsOneWidget);
    expect(find.text('오늘 완료 0회'), findsOneWidget);
    expect(find.text('25분 집중 시작'), findsOneWidget);
    expect(find.text('1분 테스트 시작'), findsOneWidget);
  });

  testWidgets('starts and stops a 25 minute focus timer', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const FocusBombApp());

    await tester.tap(find.text('25분 집중 시작'));
    await tester.pump();

    expect(find.text('25:00'), findsOneWidget);
    expect(find.text('중단'), findsOneWidget);

    await tester.tap(find.text('중단'));
    await tester.pump();

    expect(find.text('25분 집중 시작'), findsOneWidget);
    expect(find.text('1분 테스트 시작'), findsOneWidget);
  });

  testWidgets('completes the injected test timer quickly', (
    WidgetTester tester,
  ) async {
    var now = DateTime(2026, 5, 29, 9);

    await tester.pumpWidget(
      FocusBombApp(testDuration: const Duration(seconds: 1), now: () => now),
    );

    await tester.tap(find.text('1분 테스트 시작'));
    await tester.pump();

    expect(find.text('00:01'), findsOneWidget);

    now = now.add(const Duration(seconds: 2));
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text('집중 완료'), findsOneWidget);
    expect(find.text('퍼즐 시작'), findsOneWidget);
    expect(find.text('25분 집중 시작'), findsNothing);
  });

  testWidgets('enters the defuse mission after focus completion and succeeds', (
    WidgetTester tester,
  ) async {
    var now = DateTime(2026, 5, 29, 9);

    await tester.pumpWidget(
      FocusBombApp(testDuration: const Duration(seconds: 1), now: () => now),
    );

    await tester.tap(find.text('1분 테스트 시작'));
    await tester.pump();

    now = now.add(const Duration(seconds: 2));
    await tester.pump(const Duration(milliseconds: 200));

    await tester.tap(find.text('퍼즐 시작'));
    await tester.pump();

    expect(find.text('퍼즐 해체'), findsOneWidget);
    expect(find.text('1 / 3 단계'), findsOneWidget);

    await tester.tap(find.text('토이 패널 1'));
    await tester.pump();

    expect(find.text('2 / 3 단계'), findsOneWidget);

    await tester.tap(find.text('토이 패널 2'));
    await tester.pump();

    expect(find.text('3 / 3 단계'), findsOneWidget);

    await tester.tap(find.text('토이 패널 3'));
    await tester.pump();

    expect(find.text('퍼즐 완료'), findsOneWidget);
    expect(find.text('오늘 완료 1회'), findsOneWidget);
    expect(find.text('휴식 시작'), findsOneWidget);
    expect(find.text('1분 휴식 테스트'), findsOneWidget);
    expect(find.text('퍼즐 해체'), findsNothing);

    await tester.tap(find.text('휴식 시작'));
    await tester.pump();

    expect(find.text('휴식 중'), findsOneWidget);
    expect(find.text('05:00'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('resets the defuse mission to step one after a wrong panel tap', (
    WidgetTester tester,
  ) async {
    var now = DateTime(2026, 5, 29, 9);

    await tester.pumpWidget(
      FocusBombApp(testDuration: const Duration(seconds: 1), now: () => now),
    );

    await tester.tap(find.text('1분 테스트 시작'));
    await tester.pump();

    now = now.add(const Duration(seconds: 2));
    await tester.pump(const Duration(milliseconds: 200));

    await tester.tap(find.text('퍼즐 시작'));
    await tester.pump();

    await tester.tap(find.text('토이 패널 1'));
    await tester.pump();

    expect(find.text('2 / 3 단계'), findsOneWidget);

    await tester.tap(find.text('토이 패널 3'));
    await tester.pump();

    expect(find.text('1 / 3 단계'), findsOneWidget);
    expect(find.text('퍼즐 해체'), findsOneWidget);
  });

  testWidgets('increments today count and completes the rest timer', (
    WidgetTester tester,
  ) async {
    var now = DateTime(2026, 5, 29, 9);

    await tester.pumpWidget(
      FocusBombApp(
        testDuration: const Duration(seconds: 1),
        restDuration: const Duration(seconds: 1),
        now: () => now,
      ),
    );

    await _completeTestFocusAndDefuse(
      tester,
      finishFocus: () {
        now = now.add(const Duration(seconds: 2));
      },
    );

    expect(find.text('퍼즐 완료'), findsOneWidget);
    expect(find.text('오늘 완료 1회'), findsOneWidget);
    expect(find.text('휴식 시작'), findsOneWidget);

    await tester.tap(find.text('휴식 시작'));
    await tester.pump();

    expect(find.text('휴식 중'), findsOneWidget);
    expect(find.text('00:01'), findsOneWidget);

    now = now.add(const Duration(seconds: 2));
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text('휴식 완료'), findsOneWidget);
    expect(find.text('오늘 완료 1회'), findsOneWidget);
    expect(find.text('다음 집중 시작'), findsOneWidget);

    await tester.tap(find.text('다음 집중 시작'));
    await tester.pump();

    expect(find.text('집중 중'), findsOneWidget);
    expect(find.text('25:00'), findsOneWidget);
  });

  testWidgets('starts the internal one minute rest test flow', (
    WidgetTester tester,
  ) async {
    var now = DateTime(2026, 5, 29, 9);

    await tester.pumpWidget(
      FocusBombApp(
        testDuration: const Duration(seconds: 1),
        testRestDuration: const Duration(seconds: 1),
        now: () => now,
      ),
    );

    await _completeTestFocusAndDefuse(
      tester,
      finishFocus: () {
        now = now.add(const Duration(seconds: 2));
      },
    );

    await tester.tap(find.text('1분 휴식 테스트'));
    await tester.pump();

    expect(find.text('휴식 중'), findsOneWidget);
    expect(find.text('00:01'), findsOneWidget);

    now = now.add(const Duration(seconds: 2));
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text('휴식 완료'), findsOneWidget);
    expect(find.text('다음 집중 시작'), findsOneWidget);
  });

  testWidgets('loads today count and ignores counts from older dates', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({
      'focus_bomb_today_date': '2026-05-29',
      'focus_bomb_today_count': 2,
    });

    await tester.pumpWidget(FocusBombApp(now: () => DateTime(2026, 5, 29, 9)));
    await tester.pump();

    expect(find.text('오늘 완료 2회'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    SharedPreferences.setMockInitialValues({
      'focus_bomb_today_date': '2026-05-29',
      'focus_bomb_today_count': 2,
    });

    await tester.pumpWidget(FocusBombApp(now: () => DateTime(2026, 5, 30, 9)));
    await tester.pump();

    expect(find.text('오늘 완료 0회'), findsOneWidget);
  });
}

Future<void> _completeTestFocusAndDefuse(
  WidgetTester tester, {
  required void Function() finishFocus,
}) async {
  await tester.tap(find.text('1분 테스트 시작'));
  await tester.pump();

  finishFocus();
  await tester.pump(const Duration(milliseconds: 200));

  await tester.tap(find.text('퍼즐 시작'));
  await tester.pump();

  await tester.tap(find.text('토이 패널 1'));
  await tester.pump();
  await tester.tap(find.text('토이 패널 2'));
  await tester.pump();
  await tester.tap(find.text('토이 패널 3'));
  await tester.pump();
}
