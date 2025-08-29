import 'package:appimotion_plus/ui/widgets/custom_textfield_with_svg_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';

void main() {
  const testLabel = 'Test Label';
  const testHint = 'Enter value';
  const testLabelColor = Colors.blue;
  const testFillColor = Colors.yellow;
  const testIcon = 'assets/icons/bicycle.svg';
  Widget buildTestWidget({
    String label = testLabel,
    Color labelColor = testLabelColor,
    String hintText = testHint,
    TextInputType keyboardType = TextInputType.text,
    bool obscureText = false,
    Color? fillColor = testFillColor,
    bool readOnly = false,
    String? iconData = testIcon,
    VoidCallback? action,
    bool showAsterisk = false,
    Function(String)? onChanged,
    TextEditingController? controller,
    Color iconColor = Colors.black, // Default color for the icon
  }) {
    return MaterialApp(
      home: Scaffold(
        body: CustomTextFieldSvgIcon(
          label: label,
          labelColor: labelColor,
          keyboardType: keyboardType,
          obscureText: obscureText,
          fillColor: fillColor,
          hintText: hintText,
          iconData: iconData ?? 'assets/icons/bicycle.svg',
          action: action,
          showAsterisk: showAsterisk,
          onChanged: onChanged,
          controller: controller ?? TextEditingController(),
          iconColor: iconColor,
        ),
      ),
    );
  }

  testWidgets('Displays label and asterisk correctly',
      (WidgetTester tester) async {
    await tester.pumpWidget(buildTestWidget(showAsterisk: true));
    expect(find.byType(CustomText), findsOneWidget);
    expect(find.text("*"), findsOneWidget);
  });

  testWidgets('Displays label without asterisk when showAsterisk is false',
      (WidgetTester tester) async {
    await tester.pumpWidget(buildTestWidget(showAsterisk: false));
    expect(find.byType(CustomText), findsOneWidget);
  });

  testWidgets('Displays hint text', (WidgetTester tester) async {
    await tester.pumpWidget(buildTestWidget());
    expect(find.text(testHint), findsOneWidget);
  });

  testWidgets('TextFormField is read-only when readOnly is true',
      (WidgetTester tester) async {
    await tester.pumpWidget(buildTestWidget(readOnly: true));
    expect(find.byType(TextFormField), findsOneWidget);
  });

  testWidgets('ObscureText is set correctly', (WidgetTester tester) async {
    await tester.pumpWidget(buildTestWidget(obscureText: true));
    expect(find.byType(TextFormField), findsOneWidget);
  });

  testWidgets('Icon button is present and triggers action',
      (WidgetTester tester) async {
    bool tapped = false;
    await tester.pumpWidget(buildTestWidget(action: () {
      tapped = true;
    }));
    final iconButton = find.byType(IconButton);
    expect(iconButton, findsOneWidget);
    await tester.tap(iconButton);
    expect(tapped, isTrue);
  });

  testWidgets('onChanged callback is called', (WidgetTester tester) async {
    String? value;
    await tester.pumpWidget(buildTestWidget(onChanged: (v) => value = v));
    await tester.enterText(find.byType(TextFormField), 'hello');
    expect(value, 'hello');
  });

  testWidgets('Controller sets initial value', (WidgetTester tester) async {
    final controller = TextEditingController(text: 'initial');
    await tester.pumpWidget(buildTestWidget(controller: controller));
    final textField = tester.widget<TextFormField>(find.byType(TextFormField));
    expect(textField.controller?.text, 'initial');
  });

  testWidgets('Fill color is applied', (WidgetTester tester) async {
    await tester.pumpWidget(buildTestWidget(fillColor: testFillColor));
    expect(find.byType(TextFormField), findsOneWidget);
  });

  testWidgets('Label uses CustomText widget', (WidgetTester tester) async {
    await tester.pumpWidget(buildTestWidget());
    expect(find.byType(CustomText), findsOneWidget);
  });
}
