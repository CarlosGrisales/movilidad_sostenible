import 'package:appimotion_plus/ui/widgets/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('CustomDropdown Widget', () {
    const items = ['One', 'Two', 'Three'];
    const hintText = 'Select an option';

    Widget buildTestWidget({
      String? value,
      void Function(String?)? onChanged,
      String Function(String)? itemLabel,
      List<String> testItems = items,
      String testHintText = hintText,
    }) {
      return MaterialApp(
        home: Scaffold(
          body: CustomDropdown<String>(
            value: value,
            hintText: testHintText,
            items: testItems,
            itemLabel: itemLabel,
            onChanged: onChanged,
          ),
        ),
      );
    }

    testWidgets('Displays hint text when no value is selected', (tester) async {
      await tester.pumpWidget(buildTestWidget());
      expect(find.text(hintText), findsOneWidget);
    });

    testWidgets('Calls onChanged when an item is selected', (tester) async {
      String? selected;
      await tester.pumpWidget(buildTestWidget(
        onChanged: (val) => selected = val,
      ));

      await tester.tap(find.byType(DropdownButtonFormField<String>));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Two').last);
      await tester.pumpAndSettle();

      expect(selected, 'Two');
    });

    testWidgets('Displays selected value', (tester) async {
      await tester.pumpWidget(buildTestWidget(value: 'Three'));
      expect(find.text('Three'), findsOneWidget);
    });

    testWidgets('Has correct border and rounded corners', (tester) async {
      await tester.pumpWidget(buildTestWidget());
      final container = tester.widget<Container>(find.byType(Container).first);
      final decoration = container.decoration as BoxDecoration;
      expect(decoration.borderRadius, BorderRadius.circular(30.0));
      expect(decoration.border, isNotNull);
    });
  });
}
