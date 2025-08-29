import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/models/employees/awards_model.dart';
import 'package:appimotion_plus/models/employees/user_campaigns_model.dart';
import 'package:appimotion_plus/models/manegement/headquarter_model.dart';
import 'package:appimotion_plus/ui/views/points/campaing_details_view.dart';
import 'package:appimotion_plus/ui/views/points/widgets/custom_card_campaign_points.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final campaign = Campaign(
      campaignId: '1',
      clientInfo: ClientInfo(clientId: '', email: ''),
      campaignName: '',
      campaignZone: HeadquarterZoneModel(
          zoneId: '',
          country: '',
          countryState: CountryState(
              stateId: '',
              state: '',
              cities: CityModel(cityId: '', cityName: ''))),
      dateStartRedemption: '01/07/2025 00:00:00',
      dateEndRedemption: '31/07/2025 23:59:59',
      dateStartCampaign: '02/07/2025 00:00:00',
      dateEndCampaign: '31/07/2025 23:59:59',
      dateStartPoints: '03/07/2025 00:00:00',
      dateEndPoints: '31/07/2025 23:59:59',
      awards: [
        Award(id: '1', description: 'Award 1', pointsRequired: 100, state: true)
      ],
      isActive: true,
      redemptionLimit: 5,
      redemption: true);

  final exceptionDetails = ExceptionDetails(
    pointsNotAvailable: '10',
    maxRedemptionsReached: '5',
  );
  TestWidgetsFlutterBinding.ensureInitialized();
  Widget makeTestableWidget([Widget? child]) {
    return MediaQuery(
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
    );
  }

  testWidgets('CardCampaignPoints isCampaignRegular',
      (WidgetTester tester) async {
    await tester.pumpWidget(makeTestableWidget(CardCampaignPoints(
      score: UserCampaign(
        id: '1',
        user: User(userId: '1', email: '', name: ''),
        campaign: campaign,
        accumulatedPoints: 0,
        accumulatedPointsRedemption: 0,
        isCampaignRegular: true,
        canRedeemAward: true,
      ),
      errorMessages: ExceptionDetails(
          pointsNotAvailable: '10', maxRedemptionsReached: '5'),
      startDateCampaign: '',
      endDateCampaign: '',
      endPointsRedemption: '',
      onCampaignDetailsPop: () {},
    )));

    await tester.pumpAndSettle();

    expect(find.byType(CardCampaignRegular), findsOneWidget);
    await tester.tap(find.byType(CardCampaignRegular));
    await tester.pumpAndSettle();
    expect(find.byType(CampaignDetails), findsOneWidget);
  });

  testWidgets('CardCampaignPoints isCampaignRedemption',
      (WidgetTester tester) async {
    await tester.pumpWidget(makeTestableWidget(CardCampaignPoints(
      score: UserCampaign(
        id: '1',
        user: User(userId: '1', email: '', name: ''),
        campaign: campaign,
        accumulatedPoints: 10,
        isCampaignRedemption: true,
        accumulatedPointsRedemption: 10,
        canRedeemAward: true,
      ),
      errorMessages: exceptionDetails,
      startDateCampaign: '',
      endDateCampaign: '',
      endPointsRedemption: '',
      onCampaignDetailsPop: () {},
    )));

    await tester.pumpAndSettle();
    expect(find.byType(Card), findsOneWidget);
    await tester.tap(find.byType(Card));
    await tester.pumpAndSettle();
    expect(find.byType(CampaignDetails), findsOneWidget);
  });
}
