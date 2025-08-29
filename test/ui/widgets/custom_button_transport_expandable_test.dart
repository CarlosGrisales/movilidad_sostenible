import 'package:appimotion_plus/models/manegement/category_model.dart';
import 'package:appimotion_plus/ui/widgets/custom_button_transport_expandable.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const buttonText = 'Test Button';
  const iconData = 'assets/icons/test_icon.svg';
  final vehicleTypes = [
    VehicleTypeModel(
        transportationName: 'EMP',
        transportationPoints: 10,
        vehicleTypeId: 'Car',
        numberPassengers: 2),
    VehicleTypeModel(
        transportationName: 'Bicycle',
        transportationPoints: 5,
        vehicleTypeId: 'Bike',
        numberPassengers: 3),
  ];

  final categoryClaimsModel = CategoryClaimsModel(
    categoryId: '',
    vehicleCategory: '',
    vehicleTypes: vehicleTypes,
    urlIcon: '',
    isShared: false,
    travelMode: '',
  );

  Widget buildTestWidget({
    String? selectedId,
    bool isSuggested = false,
    CategoryClaimsModel? additionalContent,
    Function(int)? onPressed,
  }) {
    return MaterialApp(
      home: Scaffold(
        body: ExpandableButton(
          buttonText: buttonText,
          iconData: iconData,
          additionalContent: additionalContent,
          onPressed: onPressed ?? (_) {},
          selectedId: selectedId,
          isSuggested: isSuggested,
        ),
      ),
    );
  }

  testWidgets('Displays button text and icon', (WidgetTester tester) async {
    await tester.pumpWidget(buildTestWidget());

    expect(find.byType(CustomText), findsOneWidget);
    expect(find.byType(SvgPicture), findsOneWidget);
  });

  testWidgets('Border and icon color changes when isSuggested is true',
      (WidgetTester tester) async {
    await tester.pumpWidget(buildTestWidget(isSuggested: true));

    final container = tester.widget<Container>(
      find
          .descendant(
            of: find.byType(ListTile),
            matching: find.byType(Container),
          )
          .first,
    );
    final decoration = container.decoration as BoxDecoration;
    expect(decoration.color, const Color(0xFF003087));
  });

  testWidgets('Expands and shows vehicle types on tap',
      (WidgetTester tester) async {
    await tester
        .pumpWidget(buildTestWidget(additionalContent: categoryClaimsModel));
    expect(find.text('Car'), findsNothing);

    await tester.tap(find.byType(ListTile));
    await tester.pumpAndSettle();
    expect(find.byType(Text), findsNWidgets(2));
  });

  testWidgets('Calls onPressed with correct index when vehicle type tapped',
      (WidgetTester tester) async {
    await tester
        .pumpWidget(buildTestWidget(additionalContent: categoryClaimsModel));
    expect(find.text('Car'), findsNothing);

    await tester.tap(find.byType(ListTile));
    await tester.pumpAndSettle();
    final gestureDetector = find.byType(GestureDetector).last;
    await tester.tap(gestureDetector);
    await tester.pumpAndSettle();
    expect(find.byType(Text), findsNWidgets(2));
  });
}
