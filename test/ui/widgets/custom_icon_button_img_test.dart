import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:appimotion_plus/ui/widgets/custom_icon_button_img.dart';

void main() {
  const testSvgPath = 'assets/icons/bicycle.svg';

  Widget buildTestWidget({
    VoidCallback? onPressed,
    String svgPath = testSvgPath,
    double size = 80.0,
    Color? iconColor,
  }) {
    return MaterialApp(
      home: Scaffold(
        body: CustomIconButtonImg(
          onPressed: () {},
          svgPath: svgPath,
          size: size,
          iconColor: iconColor,
        ),
      ),
    );
  }

  testWidgets('applies iconColor when provided', (WidgetTester tester) async {
    const testColor = Colors.red;
    await tester.pumpWidget(buildTestWidget(iconColor: testColor));

    final svgPicture = tester.widget<SvgPicture>(find.byType(SvgPicture));
    expect(svgPicture.colorFilter, isNotNull);
  });

  testWidgets('does not apply colorFilter when iconColor is null',
      (WidgetTester tester) async {
    await tester.pumpWidget(buildTestWidget(iconColor: null));

    final svgPicture = tester.widget<SvgPicture>(find.byType(SvgPicture));
    expect(svgPicture.colorFilter, isNull);
  });
}
