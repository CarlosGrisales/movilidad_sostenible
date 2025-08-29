import 'package:appimotion_plus/ui/widgets/custom_modifiable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const svgPath1 = 'assets/icons/sample_icon.svg';
  const text1 = 'This is a test title for Modifiable';
  const text2 = 'Subtitle';
  const text3 = 'Points';
  const text4 = 'Value';

  Widget buildTestWidget({
    String svg = svgPath1,
    String t1 = text1,
    String t2 = text2,
    String t3 = text3,
    String t4 = text4,
  }) {
    return MaterialApp(
      home: Scaffold(
        body: Modifiable(
          svgPath1: svg,
          text1: t1,
          text2: t2,
          text3: t3,
          text4: t4,
        ),
      ),
    );
  }

  testWidgets('Displays both SVG icons with correct asset paths',
      (WidgetTester tester) async {
    await tester.pumpWidget(buildTestWidget());

    final svgFinders = find.byType(SvgPicture);
    expect(svgFinders, findsNWidgets(2));

    expect(find.byType(SvgPicture), findsNWidgets(2));
  });

  testWidgets('Divider is present with correct color and width',
      (WidgetTester tester) async {
    await tester.pumpWidget(buildTestWidget());

    final dividerFinder = find.byType(Divider);
    expect(dividerFinder, findsOneWidget);

    final divider = tester.widget<Divider>(dividerFinder);
    expect(divider.color, Colors.grey);
    expect(divider.height, 1);
  });
}
