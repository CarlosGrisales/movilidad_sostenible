import 'package:appimotion_plus/ui/widgets/custom_button_transport.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_svg/flutter_svg.dart';

void main() {
  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
  });

  testWidgets('CustomButtonTransport displays text and icon',
      (WidgetTester tester) async {
    const buttonText = 'Bus';
    const iconAsset = 'assets/icons/bus.svg';

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomButtonTransport(
            buttonText: buttonText,
            iconData: iconAsset,
            onPressed: () {},
            isSelected: false,
            isSuggested: false,
          ),
        ),
      ),
    );

    expect(find.byType(CustomText), findsOneWidget);
    expect(find.byType(SvgPicture), findsNWidgets(2));
    expect(find.byType(IconButton), findsOneWidget);
  });

  testWidgets('CustomButtonTransport calls onPressed when IconButton tapped',
      (WidgetTester tester) async {
    bool pressed = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomButtonTransport(
            buttonText: 'Metro',
            iconData: 'assets/icons/metro.svg',
            onPressed: () {
              pressed = true;
            },
            isSelected: false,
            isSuggested: false,
          ),
        ),
      ),
    );

    await tester.tap(find.byType(IconButton));
    expect(pressed, isTrue);
  });

  testWidgets('CustomButtonTransport renders with isSelected true',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomButtonTransport(
            buttonText: 'Selected',
            iconData: 'assets/icons/selected.svg',
            onPressed: () {},
            isSelected: true,
            isSuggested: false,
          ),
        ),
      ),
    );

    expect(find.byType(CustomText), findsOneWidget);
    expect(find.byType(SvgPicture), findsNWidgets(2));
  });

  testWidgets('CustomButtonTransport renders with isSuggested true',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomButtonTransport(
            buttonText: 'Suggested',
            iconData: 'assets/icons/suggested.svg',
            onPressed: () {},
            isSelected: false,
            isSuggested: true,
          ),
        ),
      ),
    );

    expect(find.byType(CustomText), findsOneWidget);
    expect(find.byType(SvgPicture), findsNWidgets(2));
  });

  testWidgets(
      'CustomButtonTransport disables IconButton when onPressed is null',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: CustomButtonTransport(
            buttonText: 'Disabled',
            iconData: 'assets/icons/disabled.svg',
            onPressed: null,
            isSelected: false,
            isSuggested: false,
          ),
        ),
      ),
    );

    final iconButton = tester.widget<IconButton>(find.byType(IconButton));
    expect(iconButton.onPressed, isNull);
  });
}
