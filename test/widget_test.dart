import 'package:flutter_test/flutter_test.dart';

import 'package:focusbomb/main.dart';

void main() {
  testWidgets('shows the app title', (WidgetTester tester) async {
    await tester.pumpWidget(const FocusBombApp());

    expect(find.text('Focus Bomb'), findsOneWidget);
  });
}
