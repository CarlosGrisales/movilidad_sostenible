import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:appimotion_plus/ui/widgets/custom_icon_button_outlined.dart';

void main() {
  testWidgets('CustomIconButtonOutlined renders icon and responds to tap',
      (WidgetTester tester) async {
    bool tapped = false;
    const testKey = Key('icon-key');

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomIconButtonOutlined(
            onPressed: () {
              tapped = true;
            },
            icon: const Icon(Icons.add, key: testKey),
          ),
        ),
      ),
    );

    // Icon is present
    expect(find.byKey(testKey), findsOneWidget);

    // Tap triggers callback
    await tester.tap(find.byType(CustomIconButtonOutlined));
    expect(tapped, isTrue);
  });

  testWidgets('CustomIconButtonOutlined uses provided color for border',
      (WidgetTester tester) async {
    const borderColor = Colors.red;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomIconButtonOutlined(
            color: borderColor,
            onPressed: () {},
            icon: const Icon(Icons.add),
          ),
        ),
      ),
    );

    final ink = tester.widget<Ink>(find.byType(Ink));
    final decoration = ink.decoration as BoxDecoration;
    final border = decoration.border as Border;
    expect(border.top.color, borderColor);
  });

  testWidgets(
      'CustomIconButtonOutlined has circular shape and white background',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomIconButtonOutlined(
            onPressed: () {},
            icon: const Icon(Icons.add),
          ),
        ),
      ),
    );

    final ink = tester.widget<Ink>(find.byType(Ink));
    final decoration = ink.decoration as BoxDecoration;
    expect(decoration.shape, BoxShape.circle);
    expect(decoration.color, Colors.white);
  });
}
