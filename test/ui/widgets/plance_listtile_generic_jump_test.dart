import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/ui/widgets/plance_listtile_generic_jump.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const mainText = 'Main Title';
  const plate = 'ABC123';
  const typeVehicule = 'Car';
  const colorText = Color.fromARGB(255, 0, 48, 135);

  Widget buildTestWidget({
    String mainText = mainText,
    String? plate,
    String? typeVehicule,
    Widget? leadingIcon,
    Widget? trailingIcon,
    double sizeTitle = 2.5,
    double sizeSubTitle = 1.6,
    Color colorText = colorText,
  }) {
    return MaterialApp(
      home: Scaffold(
        body: PlanceListTileGenericJump(
          mainText: mainText,
          plate: plate,
          typeVehicule: typeVehicule,
          leadingIcon: leadingIcon,
          trailingIcon: trailingIcon,
          sizeTitle: sizeTitle,
          sizeSubTitle: sizeSubTitle,
          colorText: colorText,
        ),
      ),
    );
  }

  testWidgets('Displays mainText in CustomText', (WidgetTester tester) async {
    await tester.pumpWidget(buildTestWidget());
    expect(find.byType(CustomText), findsOneWidget);
  });

  testWidgets('Displays subtitle when plate is provided',
      (WidgetTester tester) async {
    await tester
        .pumpWidget(buildTestWidget(plate: plate, typeVehicule: typeVehicule));
    expect(find.byType(CustomText), findsNWidgets(2));
  });

  testWidgets('Does not display subtitle when plate is null',
      (WidgetTester tester) async {
    await tester.pumpWidget(buildTestWidget());
    final listTile = tester.widget<ListTile>(find.byType(ListTile));
    expect(listTile.subtitle, isNull);
  });

  testWidgets('Displays leading and trailing icons if provided',
      (WidgetTester tester) async {
    const leadingKey = Key('leading');
    const trailingKey = Key('trailing');
    await tester.pumpWidget(buildTestWidget(
      leadingIcon: Icon(Icons.directions_car, key: leadingKey),
      trailingIcon: Icon(Icons.arrow_forward, key: trailingKey),
    ));
    expect(find.byKey(leadingKey), findsOneWidget);
    expect(find.byKey(trailingKey), findsOneWidget);
  });

  testWidgets('CustomText uses correct fontSize and color',
      (WidgetTester tester) async {
    const customFontSize = 3.0;
    const customColor = Colors.red;
    await tester.pumpWidget(buildTestWidget(
      sizeTitle: customFontSize,
      colorText: customColor,
    ));
    final customText = tester.widget<CustomText>(find.byType(CustomText));
    expect(customText.fontSize, customFontSize);
    expect(customText.textColor, customColor);
  });

  testWidgets('Subtitle CustomText uses correct fontSize',
      (WidgetTester tester) async {
    const customSubFontSize = 2.2;
    await tester.pumpWidget(buildTestWidget(
      plate: plate,
      typeVehicule: typeVehicule,
      sizeSubTitle: customSubFontSize,
    ));
    final customTexts =
        tester.widgetList<CustomText>(find.byType(CustomText)).toList();
    expect(customTexts.length, 2);
    expect(customTexts[1].fontSize, customSubFontSize);
  });
}
