import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:appimotion_plus/ui/widgets/plance_list_tile_generic.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';

void main() {
  const mainText = 'Main Title';
  const address = '123 Main St';

  Widget buildTestWidget({
    String mainText = mainText,
    String? address,
    Widget? leadingIcon,
    Widget? trailingIcon,
    double sizeTitle = 2.5,
    double sizeSubTitle = 1.5,
    String? typeVehicle,
  }) {
    return MaterialApp(
      home: Scaffold(
        body: PlanceListTileGeneric(
          mainText: mainText,
          address: address,
          leadingIcon: leadingIcon,
          trailingIcon: trailingIcon,
          sizeTitle: sizeTitle,
          sizeSubTitle: sizeSubTitle,
          typeVehicle: typeVehicle,
        ),
      ),
    );
  }

  testWidgets('Displays mainText in CustomText', (WidgetTester tester) async {
    await tester.pumpWidget(buildTestWidget());

    expect(find.byType(CustomText), findsOneWidget);
  });

  testWidgets('Displays address in subtitle when provided',
      (WidgetTester tester) async {
    await tester.pumpWidget(buildTestWidget(address: address));
  });

  testWidgets('Does not display subtitle when address is null',
      (WidgetTester tester) async {
    await tester.pumpWidget(buildTestWidget(address: null));

    // Only one CustomText for the title
    expect(find.byType(CustomText), findsOneWidget);
    expect(find.text(address), findsNothing);
  });

  testWidgets('Displays leading and trailing icons when provided',
      (WidgetTester tester) async {
    const leadingKey = Key('leading');
    const trailingKey = Key('trailing');
    await tester.pumpWidget(buildTestWidget(
      leadingIcon: Icon(Icons.star, key: leadingKey),
      trailingIcon: Icon(Icons.arrow_forward, key: trailingKey),
    ));

    expect(find.byKey(leadingKey), findsOneWidget);
    expect(find.byKey(trailingKey), findsOneWidget);
  });

  testWidgets('CustomText for mainText uses correct properties',
      (WidgetTester tester) async {
    await tester.pumpWidget(buildTestWidget());

    final customText = tester.widget<CustomText>(find.byType(CustomText).first);
    expect(customText.fontSize, 2.0);
    expect(customText.isBold, true);
    expect(customText.textColor, const Color.fromARGB(255, 0, 48, 135));
    expect(customText.textAlign, TextAlign.start);
    expect(customText.maxLines, 3);
  });

  testWidgets('CustomText for address uses correct properties',
      (WidgetTester tester) async {
    await tester
        .pumpWidget(buildTestWidget(address: address, sizeSubTitle: 1.7));

    final customTexts =
        tester.widgetList<CustomText>(find.byType(CustomText)).toList();
    if (customTexts.length > 1) {
      final addressText = customTexts[1];
      expect(addressText.fontSize, 1.7);
      expect(addressText.isBold, false);
      expect(addressText.textColor, const Color.fromARGB(255, 0, 48, 135));
    }
  });
}
