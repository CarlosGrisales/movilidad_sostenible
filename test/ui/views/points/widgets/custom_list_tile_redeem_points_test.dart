/*
awardController = ref.read(awardControllerProvider);
     143            0 :     redeemPointsDialog = ref.read(redeemPointsDialogProvider);
*/

import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/controllers/employees/award_controller.dart';
import 'package:appimotion_plus/models/employees/user_campaigns_model.dart';
import 'package:appimotion_plus/ui/views/points/dialogs/redeem_points_dialog.dart';
import 'package:appimotion_plus/ui/views/points/providers/dialog_provider.dart';
import 'package:appimotion_plus/ui/views/points/widgets/custom_list_tile_redeem_points.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'custom_list_tile_redeem_points_test.mocks.dart';

@GenerateMocks([AwardController, RedeemPointsDialog])
void main() {
  late MockRedeemPointsDialog redeemPointsDialog;
  late MockAwardController awardController;
  TestWidgetsFlutterBinding.ensureInitialized();
  Widget makeTestableWidget([Widget? child]) {
    return ProviderScope(
      overrides: [
        awardControllerProvider.overrideWithValue(awardController),
        redeemPointsDialogProvider.overrideWithValue(redeemPointsDialog),
      ],
      child: MediaQuery(
        data: const MediaQueryData(
          size: Size(360, 640),
        ),
        child: MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          home: child,
        ),
      ),
    );
  }

  setUp(() {
    redeemPointsDialog = MockRedeemPointsDialog();
    awardController = MockAwardController();
  });

  tearDown(() {
    redeemPointsDialog = MockRedeemPointsDialog();
    awardController = MockAwardController();
  });

  testWidgets('TileRedeemPoints widget redeem award with points available',
      (WidgetTester tester) async {
    when(awardController.redeemAward(any, any)).thenAnswer((_) async => {});
    when(redeemPointsDialog.prizeRedeemErrorDialog(
            title: anyNamed('title'), description: anyNamed('description')))
        .thenAnswer((_) => {});
    await tester.pumpWidget(makeTestableWidget(TileRedeemPoints(
      awardDescription: 'Test Award Description',
      points: 10,
      buttonStateName: 'Test Button State',
      awardId: 'Test Award ID',
      campaignId: 'Test Campaign ID',
      errorMessages: ExceptionDetails(
        pointsNotAvailable: 'Test Points Not Available',
        maxRedemptionsReached: 'Test Max Redemptions Reached',
      ),
      userPoints: 5,
      showButtonRedeem: true,
      canRedeem: true,
    )));

    await tester.pumpAndSettle();
    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();

    expect(find.byType(MyDialogPoints), findsOneWidget);
    await tester.tap(find.byKey(const Key('confirm_button')));
    await tester.pumpAndSettle();
  });

  testWidgets('TileRedeemPoints widget redeem award with points not available',
      (WidgetTester tester) async {
    when(awardController.redeemAward(any, any)).thenAnswer((_) async => {});
    when(redeemPointsDialog.prizeRedeemErrorDialog(
            title: anyNamed('title'), description: anyNamed('description')))
        .thenAnswer((_) => {});
    await tester.pumpWidget(makeTestableWidget(TileRedeemPoints(
      awardDescription: 'Test Award Description',
      points: 9,
      buttonStateName: 'Test Button State',
      awardId: 'Test Award ID',
      campaignId: 'Test Campaign ID',
      errorMessages: ExceptionDetails(
        pointsNotAvailable: 'Test Points Not Available',
        maxRedemptionsReached: 'Test Max Redemptions Reached',
      ),
      userPoints: 10,
      showButtonRedeem: true,
      canRedeem: false,
    )));

    await tester.pumpAndSettle();
    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();

    expect(find.byType(MyDialogPoints), findsOneWidget);
    await tester.tap(find.byKey(const Key('confirm_button')));
    await tester.pumpAndSettle();
  });

  testWidgets('TileRedeemPoints widget redeem award with points can redeem',
      (WidgetTester tester) async {
    when(awardController.redeemAward(any, any)).thenAnswer((_) async => {});
    when(redeemPointsDialog.prizeRedeemErrorDialog(
            title: anyNamed('title'), description: anyNamed('description')))
        .thenAnswer((_) => {});
    await tester.pumpWidget(makeTestableWidget(TileRedeemPoints(
      awardDescription: 'Test Award Description',
      points: 10,
      buttonStateName: 'Test Button State',
      awardId: 'Test Award ID',
      campaignId: 'Test Campaign ID',
      errorMessages: ExceptionDetails(
        pointsNotAvailable: 'Test Points Not Available',
        maxRedemptionsReached: 'Test Max Redemptions Reached',
      ),
      userPoints: 10,
      showButtonRedeem: true,
      canRedeem: true,
    )));

    await tester.pumpAndSettle();
    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();

    expect(find.byType(MyDialogPoints), findsOneWidget);
    await tester.tap(find.byKey(const Key('confirm_button')));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('cancel_button')));
    await tester.pumpAndSettle();

    expect(find.byType(TileRedeemPoints), findsOneWidget);
  });
}
