import 'package:appimotion_plus/ui/widgets/custom_textfiel_info.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const testIconPath = 'assets/images/car.png';
  const testTitle = 'Test Title';
  const testSubtitle = 'Test Subtitle';

  Widget buildTestWidget({
    String iconData = testIconPath,
    String title = testTitle,
    String subtitle = testSubtitle,
  }) {
    return MaterialApp(
      home: Scaffold(
        body: CustomTextfielInfo(
          iconData: iconData,
          title: title,
          subtitle: subtitle,
        ),
      ),
    );
  }

  testWidgets('Displays subtitle and title correctly',
      (WidgetTester tester) async {
    await tester.pumpWidget(buildTestWidget());

    expect(find.byType(CustomText), findsNWidgets(2));
  });

  testWidgets('Displays image with correct asset path',
      (WidgetTester tester) async {
    await tester.pumpWidget(buildTestWidget());

    final image = tester.widget<Image>(find.byType(Image));
    final imageProvider = image.image as AssetImage;
    expect(imageProvider.assetName, testIconPath);
  });

  testWidgets('Title text is ellipsized and single line',
      (WidgetTester tester) async {
    await tester.pumpWidget(
        buildTestWidget(title: 'A very long title that should be ellipsized'));

    final customTextFinder = find.descendant(
      of: find.byType(Flexible),
      matching: find.byType(CustomText),
    );
    final customText = tester.widget<CustomText>(customTextFinder);
    expect(customText.maxLines, 1);
    expect(customText.overflow, TextOverflow.ellipsis);
  });
}
