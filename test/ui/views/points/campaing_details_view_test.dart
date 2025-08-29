import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/models/employees/awards_model.dart';
import 'package:appimotion_plus/models/employees/user_campaigns_model.dart';
import 'package:appimotion_plus/models/manegement/headquarter_model.dart';
import 'package:appimotion_plus/ui/views/points/campaing_details_view.dart';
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

  final campaign2 = Campaign(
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
      dateStartRedemption: '28/06/2025 00:00:00',
      dateEndRedemption: '29/06/2025 23:59:59',
      dateStartCampaign: '28/06/2025 00:00:00',
      dateEndCampaign: '29/06/2025 23:59:59',
      dateStartPoints: '28/06/2025 00:00:00',
      dateEndPoints: '29/06/2025 23:59:59',
      awards: [
        Award(id: '1', description: 'Award 1', pointsRequired: 100, state: true)
      ],
      isActive: true,
      redemptionLimit: 5,
      redemption: true);

  final userCampaign = UserCampaign(
    id: '1',
    user: User(userId: '1', email: '', name: ''),
    campaign: campaign,
    accumulatedPoints: 0,
    isCampaignRedemption: true,
    accumulatedPointsRedemption: 0,
    canRedeemAward: true,
  );

  final exceptionDetails = ExceptionDetails(
    pointsNotAvailable: '10',
    maxRedemptionsReached: '5',
  );
  Widget appMock({Widget? child}) {
    return MaterialApp(
      title: 'Appimotion Plus',
      locale: const Locale('en'),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: child,
    );
  }

  setUp(() {
    TestWidgetsFlutterBinding.ensureInitialized();
  });

  testWidgets('CampaignDetails displays correctly',
      (WidgetTester tester) async {
    await tester.pumpWidget(appMock(
      child: CampaignDetails(
        score: userCampaign,
        errorMessages: exceptionDetails,
        startDateCampaign: '2022-01-01',
        endDateCampaign: '2022-01-31',
        endPointsRedemption: '2022-01-15',
        showButtonRedeem: true,
      ),
    ));

    await tester.pumpAndSettle();
  });

  testWidgets('CampaignDetails displays campaign end',
      (WidgetTester tester) async {
    await tester.pumpWidget(appMock(
      child: CampaignDetails(
        score: UserCampaign(
            id: '1',
            user: User(userId: '1', email: '', name: ''),
            campaign: campaign,
            accumulatedPoints: 0,
            accumulatedPointsRedemption: 0,
            canRedeemAward: false,
            isCampaignRedemption: null,
            isCampaignRegular: true),
        errorMessages: exceptionDetails,
        startDateCampaign: '2025-07-01',
        endDateCampaign: '2025-07-31',
        endPointsRedemption: '2025-07-15',
        showButtonRedeem: true,
      ),
    ));

    await tester.pumpAndSettle();
  });

  testWidgets('CampaignDetails ', (WidgetTester tester) async {
    await tester.pumpWidget(appMock(
      child: CampaignDetails(
        score: UserCampaign(
          id: '1',
          user: User(userId: '1', email: '', name: ''),
          campaign: campaign2,
          accumulatedPoints: 10,
          isCampaignRedemption: true,
          accumulatedPointsRedemption: 10,
          canRedeemAward: true,
        ),
        errorMessages: exceptionDetails,
        startDateCampaign: '2022-01-01',
        endDateCampaign: '2022-01-31',
        endPointsRedemption: '2022-01-15',
        showButtonRedeem: true,
      ),
    ));

    await tester.pumpAndSettle();
    expect(find.byType(ListView), findsOneWidget);
  });

  testWidgets('can pop', (WidgetTester tester) async {
    await tester.pumpWidget(appMock(
        child: SizedBox(
      key: const Key('dummy'),
      child: Builder(builder: (context) {
        return ElevatedButton(
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => CampaignDetails(
                  score: userCampaign,
                  errorMessages: exceptionDetails,
                  startDateCampaign: '2022-01-01',
                  endDateCampaign: '2022-01-31',
                  endPointsRedemption: '2022-01-15',
                  showButtonRedeem: true,
                ),
              ),
            );
          },
          child: const Text('Go'),
        );
      }),
    )));

    await tester.tap(find.byType(ElevatedButton));
    await tester.pumpAndSettle();
    expect(find.byType(CampaignDetails), findsOneWidget);
    await tester.tap(find.byType(IconButton).first);
    await tester.pumpAndSettle();
    expect(find.byType(CampaignDetails), findsNothing);
    expect(find.byKey(const Key('dummy')), findsOneWidget);
  });
}
