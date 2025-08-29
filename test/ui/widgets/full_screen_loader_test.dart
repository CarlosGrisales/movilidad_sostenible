import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:appimotion_plus/ui/widgets/full_screen_loader.dart';

void main() {
  testWidgets('FullScreenLoader displays a Scaffold',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: FullScreenLoader(),
      ),
    );

    expect(find.byType(Scaffold), findsOneWidget);
  });

  testWidgets('FullScreenLoader centers an Image.asset',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: FullScreenLoader(),
      ),
    );

    final centerFinder = find.byType(Center);
    expect(centerFinder, findsOneWidget);

    final imageFinder = find.descendant(
      of: centerFinder,
      matching: find.byType(Image),
    );
    expect(imageFinder, findsOneWidget);

    final image = tester.widget<Image>(imageFinder);
    expect(image.image, isA<AssetImage>());
    final assetImage = image.image as AssetImage;
    expect(assetImage.assetName, 'assets/images/cargando.gif');
    expect(image.fit, BoxFit.cover);
    expect(image.width, double.infinity);
    expect(image.height, double.infinity);
  });
}
