import 'package:appimotion_plus/ui/widgets/custom_icon_button_img.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:appimotion_plus/ui/widgets/custom_card_carpooling_list.dart';

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
  });

  testWidgets('CustomCarCarpoolingList renders header and body',
      (WidgetTester tester) async {
    const header = Text('Header');
    const body = Text('Body');
    await tester.pumpWidget(
      const MaterialApp(
        home: CustomCarCarpoolingList(
          header: header,
          body: body,
        ),
      ),
    );
    expect(find.text('Header'), findsOneWidget);
    expect(find.text('Body'), findsOneWidget);
  });

  testWidgets(
      'CustomCarCarpoolingList shows delete and edit buttons when opcionBotton is true',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: CustomCarCarpoolingList(
          opcionBotton: true,
        ),
      ),
    );
    expect(find.byType(CustomIconButtonImg), findsNWidgets(2));
    expect(
        find.byWidgetPredicate((widget) =>
            widget is CustomIconButtonImg &&
            widget.svgPath == 'assets/icons/Line_delete_40.svg'),
        findsOneWidget);
    expect(
        find.byWidgetPredicate((widget) =>
            widget is CustomIconButtonImg &&
            widget.svgPath == 'assets/icons/Line_edit_40.svg'),
        findsOneWidget);
  });

  testWidgets(
      'CustomCarCarpoolingList shows chat and call buttons when opcionBotton is false',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: CustomCarCarpoolingList(
          opcionBotton: false,
        ),
      ),
    );
    expect(find.byType(CustomIconButtonImg), findsNWidgets(2));
    expect(
        find.byWidgetPredicate((widget) =>
            widget is CustomIconButtonImg &&
            widget.svgPath == 'assets/icons/Solid_chat_40.svg'),
        findsOneWidget);
    expect(
        find.byWidgetPredicate((widget) =>
            widget is CustomIconButtonImg &&
            widget.svgPath == 'assets/icons/Solid_call_40.svg'),
        findsOneWidget);
  });

  testWidgets('CustomCarCarpoolingList calls onPressedPri and onPressedSec',
      (WidgetTester tester) async {
    bool priPressed = false;
    bool secPressed = false;
    await tester.pumpWidget(
      MaterialApp(
        home: CustomCarCarpoolingList(
          opcionBotton: true,
          onPressedPri: () => priPressed = true,
          onPressedSec: () => secPressed = true,
        ),
      ),
    );
    final priButton = find.byWidgetPredicate((widget) =>
        widget is CustomIconButtonImg &&
        widget.svgPath == 'assets/icons/Line_delete_40.svg');
    final secButton = find.byWidgetPredicate((widget) =>
        widget is CustomIconButtonImg &&
        widget.svgPath == 'assets/icons/Line_edit_40.svg');
    await tester.tap(priButton);
    await tester.tap(secButton);
    expect(priPressed, isTrue);
    expect(secPressed, isTrue);
  });
}
