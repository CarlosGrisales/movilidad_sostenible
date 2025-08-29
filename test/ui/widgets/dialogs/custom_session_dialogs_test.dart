import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/config/routers/app_router.dart';
import 'package:appimotion_plus/controllers/identity/authentication_with_microsoft.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_session_dialogs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'custom_session_dialogs_test.mocks.dart';

@GenerateMocks([AuthMicrosoft, CustomNavigator])
void main() {
  setUpAll(TestWidgetsFlutterBinding.ensureInitialized);

  late BuildContext testContext;
  final customNavigator = MockCustomNavigator();
  final authMicrosoft = MockAuthMicrosoft();
  Widget buildTestWidget(Widget child) {
    return ProviderScope(
      overrides: [
        customNavigatorProvider.overrideWithValue(customNavigator),
        authMicrosoftProvider.overrideWithValue(authMicrosoft),
      ],
      child: MaterialApp(
        home: Scaffold(body: Builder(builder: (context) {
          testContext = context;
          return child;
        })),
        locale: const Locale('en'),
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
      ),
    );
  }

  testWidgets('CustomDialogButton renders all widgets',
      (WidgetTester tester) async {
    when(authMicrosoft.logoutUser()).thenAnswer((_) async {});
    when(customNavigator.pop()).thenAnswer((_) {});
    when(customNavigator.pushAndRemoveUntil(any)).thenAnswer((_) {});
    await tester.pumpWidget(buildTestWidget(const SizedBox()));
    await tester.pumpAndSettle();
    final sessionDialog = CustomSessionDialogs(context: testContext);
    sessionDialog.showSessionExpiredDialog();

    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.byType(FilledButton), findsOneWidget);

    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();

    verify(authMicrosoft.logoutUser()).called(1);
    verify(customNavigator.pop()).called(1);
    verify(customNavigator.pushAndRemoveUntil(any)).called(1);
  });
}
