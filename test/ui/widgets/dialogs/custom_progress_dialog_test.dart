import 'package:appimotion_plus/ui/widgets/dialogs/custom_progress_dialog.dart';
import 'package:appimotion_plus/ui/widgets/full_screen_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late BuildContext testContext;

  Widget buildTestWidget({required Widget child}) {
    return MaterialApp(
      home: Builder(
        builder: (context) {
          testContext = context;
          return child;
        },
      ),
    );
  }

  testWidgets('CustomProgressDialog shows and dismisses dialog',
      (WidgetTester tester) async {
    await tester.pumpWidget(buildTestWidget(child: const SizedBox()));

    final dialog = CustomProgressDialog(context: testContext);

    // Show the dialog
    dialog.show();
    await tester.pumpAndSettle();

    // Check if FullScreenLoader is present
    expect(find.byType(FullScreenLoader), findsOneWidget);

    // Dismiss the dialog
    dialog.dissmiss();
    await tester.pumpAndSettle();

    // FullScreenLoader should not be present anymore
    expect(find.byType(FullScreenLoader), findsNothing);
  });
}
