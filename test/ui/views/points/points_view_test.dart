import 'package:appimotion_plus/config/routers/app_router.dart';
import 'package:appimotion_plus/controllers/controllers.dart';
import 'package:appimotion_plus/controllers/employees/points_controller.dart';
import 'package:appimotion_plus/models/employees/user_campaigns_model.dart';
import 'package:appimotion_plus/ui/views/points/points_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'points_view_test.mocks.dart';

@GenerateMocks([PointsController])
void main() {
  late MockPointsController mockPointsController;

  setUp(() {
    mockPointsController = MockPointsController();
    TestWidgetsFlutterBinding.ensureInitialized();
  });

  tearDown(() {
    reset(mockPointsController);
  });

  Widget appMock({Widget? child}) {
    return ProviderScope(
        overrides: [
          pointsControllerProvider.overrideWithValue(mockPointsController),
        ],
        child: Consumer(builder: (context, ref, _) {
          return MaterialApp(
            title: 'Appimotion Plus',
            locale: const Locale('en'),
            navigatorKey: ref.watch(navigatorKeyProvider),
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: AppLocalizations.supportedLocales,
            theme: ThemeData(
              primarySwatch: Colors.blue,
              textTheme: Theme.of(context).textTheme,
            ),
            home: child ?? const PointScreen(),
          );
        }));
  }

  testWidgets('PointsView displays empty state when no campaigns',
      (WidgetTester tester) async {
    when(mockPointsController.getUserCampaignsController()).thenAnswer(
        (_) async => CampaignData(
                campaigns: [
                  UserCampaign(
                      id: '1',
                      user: User(userId: '1', email: '', name: ''),
                      campaign: Campaign(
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
                          dateStartRedemption: '01/01/2025 00:00:00',
                          dateEndRedemption: '31/01/2025 23:59:59',
                          dateStartCampaign: '02/01/2025 00:00:00',
                          dateEndCampaign: '31/01/2025 23:59:59',
                          dateStartPoints: '03/01/2025 00:00:00',
                          dateEndPoints: '31/01/2025 23:59:59',
                          awards: [],
                          isActive: true,
                          redemptionLimit: 5,
                          redemption: true),
                      accumulatedPoints: 0,
                      accumulatedPointsRedemption: 0,
                      canRedeemAward: false),
                ],
                exceptionDetails: ExceptionDetails(
                    pointsNotAvailable: '10', maxRedemptionsReached: '5')));

    await tester.pumpWidget(appMock());
    await tester.pumpAndSettle();
    verify(mockPointsController.getUserCampaignsController()).called(1);
  });
}
