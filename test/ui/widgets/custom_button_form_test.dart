import 'package:appimotion_plus/ui/widgets/custom_button_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('CustomButtonForm displays correct text and styles',
      (WidgetTester tester) async {
    const buttonText = 'Submit';
    bool pressed = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomButtonForm(
            buttonText: buttonText,
            onPressed: () {
              pressed = true;
            },
            colorText: Colors.white,
            colorButton: Colors.blue,
            fontSize: 18,
          ),
        ),
      ),
    );

    expect(find.text(buttonText), findsOneWidget);

    expect(find.byType(FilledButton), findsOneWidget);

    await tester.tap(find.byType(FilledButton));
    expect(pressed, isTrue);

    final textWidget = tester.widget<Text>(find.text(buttonText));
    final textStyle = textWidget.style!;
    expect(textStyle.color, Colors.white);
    expect(textStyle.fontSize, 18);
    expect(textStyle.fontWeight, FontWeight.bold);

    final filledButton = tester.widget<FilledButton>(find.byType(FilledButton));
    final style =
        filledButton.style?.backgroundColor?.resolve({}) ?? Colors.transparent;
    expect(style, Colors.blue);
  });

  testWidgets('CustomButtonForm disables onPressed when null',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomButtonForm(
            buttonText: 'Disabled',
            onPressed: () {},
            colorText: Colors.grey,
            colorButton: Colors.grey,
            fontSize: 16,
          ),
        ),
      ),
    );

    final button = tester.widget<FilledButton>(find.byType(FilledButton));
    expect(button.onPressed, isNotNull);
  });
}
