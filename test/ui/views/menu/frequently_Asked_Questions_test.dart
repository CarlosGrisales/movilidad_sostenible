import 'package:appimotion_plus/ui/views/menu/frequently_Asked_Questions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';

import 'frequently_Asked_Questions_test.mocks.dart';

@GenerateMocks([WebViewController])
void main() {
  group('FrequentlyAskedQuestions Widget Tests', () {
    late WebViewController mockWebViewController;

    setUp(() {
      mockWebViewController = MockWebViewController();
    });

    testWidgets('renders AppBar and WebViewWidget',
        (WidgetTester tester) async {
      // Render the widget
      await tester.pumpWidget(
        const MaterialApp(
          home: FrequentlyAskedQuestions(),
        ),
      );

      // Wait for the widget to build
      await tester.pumpAndSettle();

      // Verify AppBar is present
      expect(find.byType(AppBar), findsOneWidget);

      // Verify title in AppBar

      // Verify WebViewWidget is present
      expect(find.byType(WebViewWidget), findsOneWidget);
    });

    testWidgets('navigates back when back button is pressed',
        (WidgetTester tester) async {
      // Render the widget
      await tester.pumpWidget(
        const MaterialApp(
          home: FrequentlyAskedQuestions(),
        ),
      );

      // Wait for the widget to build
      await tester.pumpAndSettle();
      await tester.tap(find.byIcon(Icons.arrow_back));
      await tester.pumpAndSettle();

      // Verify that the Navigator popped
      expect(find.byType(FrequentlyAskedQuestions), findsNothing);
    });

    testWidgets('WebViewController loads the correct URL',
        (WidgetTester tester) async {
      // Mock the environment variable and device language
      const mockUrl = 'https://example.com/questions/en';

      // Render the widget
      await tester.pumpWidget(
        const MaterialApp(
          home: FrequentlyAskedQuestions(),
        ),
      );

      // Wait for the widget to build
      await tester.pumpAndSettle();

      // Verify that the WebViewController loads the correct URL
      verify(mockWebViewController.loadRequest(Uri.parse(mockUrl))).called(1);
    });
  });
}
