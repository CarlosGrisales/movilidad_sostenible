import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('CustomText displays text with default styles',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: CustomText(
            text: 'Hello',
            fontSize: 16,
          ),
        ),
      ),
    );

    final richText = tester.widget<RichText>(find.byType(RichText));
    final textSpan = richText.text as TextSpan;
    expect(textSpan.children!.first.toPlainText(), 'Hello');
    expect(textSpan.style!.fontWeight, FontWeight.w600);
    expect(textSpan.style!.color, const Color(0xFF003087));
  });

  testWidgets('CustomText applies bold, underline, color, and alignment',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: CustomText(
            text: 'Bold Underlined',
            fontSize: 20,
            textColor: Colors.green,
            isBold: true,
            isUnderlined: true,
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );

    final richText = tester.widget<RichText>(find.byType(RichText));
    expect(richText.textAlign, TextAlign.center);

    final textSpan = richText.text as TextSpan;
    expect(textSpan.style!.fontWeight, FontWeight.bold);
    expect(textSpan.style!.color, Colors.green);
    expect(textSpan.style!.decoration, TextDecoration.underline);
  });

  testWidgets('CustomText shows asterisk when showAsterisk is true',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: CustomText(
            text: 'Required',
            fontSize: 14,
            showAsterisk: true,
          ),
        ),
      ),
    );

    final richText = tester.widget<RichText>(find.byType(RichText));
    final textSpan = richText.text as TextSpan;
    expect(textSpan.children!.length, 2);
    expect(textSpan.children![1].toPlainText(), '*');
    final asteriskSpan = textSpan.children![1] as TextSpan;
    expect(asteriskSpan.style!.color, Colors.red);
  });

  testWidgets('CustomText respects maxLines and overflow',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 50,
            child: CustomText(
              text: 'This is a long text',
              fontSize: 12,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ),
    );

    final richText = tester.widget<RichText>(find.byType(RichText));
    expect(richText.maxLines, 1);
  });
}
