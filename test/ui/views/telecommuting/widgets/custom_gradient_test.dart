import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:appimotion_plus/ui/views/telecommuting/widgets/custom_gradient.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Widget makeTestableWidget(Widget child) {
    return MaterialApp(
      locale: const Locale('en'),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('en')],
      home: Scaffold(body: child),
    );
  }

  testWidgets('GradientContainer renders all main widgets', (tester) async {
    await tester.pumpWidget(
        makeTestableWidget(const GradientContainer(height: 10, width: 100)));

    expect(find.byType(CustomText), findsWidgets);

    expect(find.byType(SvgPicture), findsOneWidget);

    expect(find.byType(Text), findsWidgets);

    expect(find.byType(GradientLine), findsNWidgets(3));
  });

  testWidgets('GradientLine renders with correct size and gradient',
      (tester) async {
    const height = 5.0;
    const width = 50.0;
    const colors = [Colors.red, Colors.green, Colors.blue];
    const begin = Alignment.topLeft;
    const end = Alignment.bottomRight;

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: GradientLine(
            height: height,
            width: width,
            colors: colors,
            begin: begin,
            end: end,
          ),
        ),
      ),
    );

    final container = tester.widget<Container>(find.byType(Container));
    final decoration = container.decoration as BoxDecoration;
    final gradient = decoration.gradient as LinearGradient;

    expect(gradient.colors, colors);
    expect(gradient.begin, begin);
    expect(gradient.end, end);
  });
}
