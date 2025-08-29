import 'package:appimotion_plus/ui/widgets/custom_column_body.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CustomColumnWithRows', () {
    testWidgets('uses CustomText widgets for all fields',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: CustomColumnWithRows(
              text1: 'A',
              text2: 'B',
              text3: 'C',
              text4: 'D',
              text5: 'E',
              text6: 'F',
              text7: 'G',
              text8: 'H',
            ),
          ),
        ),
      );

      // There should be 8 CustomText widgets
      expect(find.byType(CustomText), findsNWidgets(8));
    });

    testWidgets('applies correct styles and overflow',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: CustomColumnWithRows(
              text1: 'T1',
              text2: 'T2',
              text3: 'T3',
              text4: 'T4',
              text5: 'T5',
              text6: 'T6',
              text7: 'T7',
              text8: 'T8',
            ),
          ),
        ),
      );

      final customTexts =
          tester.widgetList<CustomText>(find.byType(CustomText)).toList();

      // Check color and bold for first column
      for (int i = 0; i < 4; i++) {
        expect(customTexts[i].isBold, true);
        expect(customTexts[i].textColor, const Color(0xFF003087));
      }

      // Check color and bold for second column
      for (int i = 4; i < 8; i++) {
        expect(customTexts[i].isBold, true);
        expect(customTexts[i].textColor, Colors.blue);
      }

      // Check overflow for text7 and text8
      expect(customTexts[6].overflow, TextOverflow.ellipsis);
      expect(customTexts[7].overflow, TextOverflow.ellipsis);
    });
  });
}
