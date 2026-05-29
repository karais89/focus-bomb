import 'package:flutter_test/flutter_test.dart';

import 'package:focusbomb/main.dart';

void main() {
  testWidgets('shows the start screen', (WidgetTester tester) async {
    await tester.pumpWidget(const FocusBombApp());

    expect(find.text('Focus Bomb'), findsOneWidget);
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
    expect(find.text('25분 집중 시작'), findsNothing);
  });
}
