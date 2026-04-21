import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:imposter/widgets/app_button.dart';

void main() {
  testWidgets('AppButton renders and handles tap', (WidgetTester tester) async {
    var tapped = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AppButton(
            label: 'اختبار',
            onPressed: () => tapped = true,
          ),
        ),
      ),
    );

    expect(find.text('اختبار'), findsOneWidget);
    await tester.tap(find.byType(AppButton));
    await tester.pump();
    expect(tapped, isTrue);
  });
}
