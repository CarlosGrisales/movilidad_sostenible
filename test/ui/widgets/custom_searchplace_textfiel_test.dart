import 'package:appimotion_plus/ui/widgets/custom_searchplace_textfiel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';

void main() {
  Widget buildTestWidget({
    required TextEditingController controller,
    required void Function(String) onPressed,
    String? hintText,
    Locale locale = const Locale('en'),
  }) {
    return MaterialApp(
      locale: locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'),
        Locale('es'),
      ],
      home: Scaffold(
        body: SearchPlaceTextField(
          controller: controller,
          onPressed: onPressed,
          hintText: hintText,
        ),
      ),
    );
  }

  testWidgets('Renders TextField with default hint',
      (WidgetTester tester) async {
    final controller = TextEditingController();
    await tester
        .pumpWidget(buildTestWidget(controller: controller, onPressed: (_) {}));
    expect(find.byType(TextField), findsOneWidget);
    expect(find.text('Buscar ubicación'), findsOneWidget);
  });

  testWidgets('Renders TextField with custom hint',
      (WidgetTester tester) async {
    final controller = TextEditingController();
    await tester.pumpWidget(buildTestWidget(
      controller: controller,
      onPressed: (_) {},
      hintText: 'Custom Hint',
    ));
    expect(find.text('Custom Hint'), findsOneWidget);
  });

  testWidgets('Search button is not visible when TextField is empty',
      (WidgetTester tester) async {
    final controller = TextEditingController();
    await tester
        .pumpWidget(buildTestWidget(controller: controller, onPressed: (_) {}));
    expect(find.byType(ElevatedButton), findsNothing);
  });

  testWidgets('Search button appears when TextField has text',
      (WidgetTester tester) async {
    final controller = TextEditingController();
    await tester
        .pumpWidget(buildTestWidget(controller: controller, onPressed: (_) {}));
    controller.text = 'Some place';
    await tester.pumpAndSettle();
    expect(find.byType(ElevatedButton), findsOneWidget);
  });

  testWidgets('Search button calls onPressed with correct text',
      (WidgetTester tester) async {
    final controller = TextEditingController();
    String? pressedText;
    await tester.pumpWidget(buildTestWidget(
      controller: controller,
      onPressed: (text) => pressedText = text,
    ));
    controller.text = 'Test location';
    await tester.pumpAndSettle();
    await tester.tap(find.byType(ElevatedButton));
    expect(pressedText, 'Test location');
  });

  testWidgets('Suffix icon is search icon', (WidgetTester tester) async {
    final controller = TextEditingController();
    await tester
        .pumpWidget(buildTestWidget(controller: controller, onPressed: (_) {}));
    final textField = tester.widget<TextField>(find.byType(TextField));
    final inputDecoration = textField.decoration!;
    expect(inputDecoration.suffixIcon, isA<Icon>());
    final icon = inputDecoration.suffixIcon as Icon;
    expect(icon.icon, Icons.search);
  });
}
