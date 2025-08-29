import 'package:appimotion_plus/config/routers/app_router.dart';
import 'package:appimotion_plus/controllers/controllers.dart';
import 'package:appimotion_plus/controllers/manegement/category_controller.dart';
import 'package:appimotion_plus/ui/views/register/processing_personal_data.dart';
import 'package:appimotion_plus/ui/views/register/term_and_conditions_view.dart';
import 'package:appimotion_plus/ui/widgets/custom_dropdown.dart';
import 'package:appimotion_plus/utils/globals.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'package:webview_flutter_platform_interface/webview_flutter_platform_interface.dart';

import '../../../init_data.dart';
import 'register_form_work_information_test.mocks.dart';

@GenerateMocks([
  HeadquarterController,
  CategoryController,
  CustomNavigator,
  WebViewPlatform,
  PlatformNavigationDelegate,
  PlatformWebViewController
])
void main() {
  final model = FirstInformationModel(
      userId: 'userId',
      name: 'name',
      lastName: 'lastName',
      birthDate: '',
      prefix: '57',
      phone: '123445666',
      genderId: '1');
  late MockHeadquarterController mockHeadquarterController;
  late MockCategoryController mockCategoryController;
  late MockCustomNavigator mockCustomNavigator;

  Widget appMock({Widget? child, FirstInformationModel? firstModel}) {
    return MediaQuery(
      data: const MediaQueryData(size: Size(360, 640)),
      child: ProviderScope(
          overrides: [
            headquarterControllerProvider
                .overrideWithValue(mockHeadquarterController),
            categoryControllerProvider
                .overrideWithValue(mockCategoryController),
            customNavigatorProvider.overrideWithValue(mockCustomNavigator),
          ],
          child: Consumer(builder: (context, ref, _) {
            deviceLanguage = 'en';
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
              home: child ??
                  RegisterWorkInformation(
                      userId: 'userId',
                      clienteId: 'clienteId',
                      firstInformationModel: firstModel ?? model,
                      email: 'email'),
            );
          })),
    );
  }

  setUp(() {
    mockHeadquarterController = MockHeadquarterController();
    mockCategoryController = MockCategoryController();
    mockCustomNavigator = MockCustomNavigator();
    TestWidgetsFlutterBinding.ensureInitialized();
    iniDataTest();
    WebViewPlatform.instance = TestWebViewPlatform();
  });

  tearDown(() {
    reset(mockHeadquarterController);
    reset(mockCategoryController);
  });

  testWidgets('renders correctly', (WidgetTester tester) async {
    when(mockHeadquarterController.headquarterVerifyController(
            clientId: anyNamed('clientId')))
        .thenAnswer((_) async => []);

    await tester.pumpWidget(appMock());
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const Key('submitButton')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('submitButton')));
    await tester.pumpAndSettle();
    verifyNever(mockCategoryController.categoryVerifyController(
        clienteId: anyNamed('clienteId'),
        email: anyNamed('email'),
        firstInformationModel: anyNamed('firstInformationModel'),
        workInformationModel: anyNamed('workInformationModel')));
  });

  testWidgets('faile load data', (WidgetTester tester) async {
    when(mockHeadquarterController.headquarterVerifyController(
            clientId: anyNamed('clientId')))
        .thenThrow(Exception('Error'));

    await tester.pumpWidget(appMock());
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsOneWidget);
    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();
  });

  testWidgets('navigate links', (WidgetTester tester) async {
    when(mockHeadquarterController.headquarterVerifyController(
            clientId: anyNamed('clientId')))
        .thenAnswer((_) async => []);
    await tester.pumpWidget(appMock());
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.byKey(const Key('termsLink')));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('termsLink')));
    await tester.pumpAndSettle();
    expect(find.byType(TermAndConditions), findsOneWidget);
    await tester.tap(find.byType(IconButton));
    await tester.pumpAndSettle();
    expect(find.byType(RegisterWorkInformation), findsOneWidget);

    await tester.ensureVisible(find.byKey(const Key('personalDataLink')));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('personalDataLink')));
    await tester.pumpAndSettle();
    expect(find.byType(ProcessingPersonalData), findsOneWidget);
    await tester.tap(find.byType(IconButton));
    await tester.pumpAndSettle();
    expect(find.byType(RegisterWorkInformation), findsOneWidget);
  });

  testWidgets('Submits form with valid data', (WidgetTester tester) async {
    when(mockCustomNavigator.push(any)).thenAnswer((_) => {});
    when(mockCategoryController.categoryVerifyController(
            clienteId: anyNamed('clienteId'),
            email: anyNamed('email'),
            firstInformationModel: anyNamed('firstInformationModel'),
            workInformationModel: anyNamed('workInformationModel')))
        .thenAnswer((_) async => [
              CategoryClaimsModel(
                  categoryId: '',
                  vehicleCategory: '',
                  vehicleTypes: [],
                  urlIcon: '',
                  isShared: true,
                  travelMode: '')
            ]);
    when(mockHeadquarterController.headquarterVerifyController(
            clientId: anyNamed('clientId')))
        .thenAnswer((_) async => [
              HeadquartersModel(
                headquartersId: 'headquartersId',
                headquartersName: 'headquartersName',
                areas: [
                  AreaModel(
                      areaId: 'areaId', areaName: 'areaName', isActive: true)
                ],
                headquartersZone: HeadquarterZoneModel(
                    country: 'Colombia',
                    zoneId: '1',
                    countryState: CountryState(
                        stateId: 'stateId',
                        state: 'state',
                        cities:
                            CityModel(cityId: 'cityId', cityName: 'cityName'))),
              ),
            ]);

    await tester.pumpWidget(appMock());
    await tester.pumpAndSettle();
    expect(find.byType(CustomDropdown<HeadquartersModel>), findsOneWidget);
    expect(find.byType(CustomDropdown<AreaModel>), findsOneWidget);
    expect(find.byType(CustomDropdown<CityModel>), findsOneWidget);

    await tester.enterText(
        find.byKey(const Key('addressField')), '123 Main St');
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.byType(CustomDropdown<HeadquartersModel>));
    await tester.pumpAndSettle();

    await tester.tap(find.byType(CustomDropdown<HeadquartersModel>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('headquartersName'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.byType(CustomDropdown<CityModel>));
    await tester.pumpAndSettle();

    await tester.tap(find.byType(CustomDropdown<CityModel>));
    await tester.pumpAndSettle();

    await tester.tap(find.text('cityName'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.byType(CustomDropdown<AreaModel>));
    await tester.pumpAndSettle();

    await tester.tap(find.byType(CustomDropdown<AreaModel>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('areaName'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.byKey(const Key('businessDaysTile')));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('businessDaysTile')));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.byType(ChoiceChip).first);
    await tester.pumpAndSettle();

    await tester.tap(find.byType(ChoiceChip).first);
    await tester.pumpAndSettle();
    await tester.tap(find.byType(ChoiceChip).first);
    await tester.pumpAndSettle();
    await tester.tap(find.byType(ChoiceChip).first);
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.byKey(const Key('submitButton')));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('termsCheckbox')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('personalDataCheckbox')));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('submitButton')));
    await tester.pumpAndSettle();

    verify(mockCategoryController.categoryVerifyController(
      clienteId: 'clienteId',
      email: 'email',
      firstInformationModel: model,
      workInformationModel: anyNamed('workInformationModel'),
    )).called(1);
    verify(mockCustomNavigator.push(any)).called(1);

    reset(mockCategoryController);
    reset(mockCustomNavigator);
    when(mockCategoryController.categoryVerifyController(
            clienteId: anyNamed('clienteId'),
            email: anyNamed('email'),
            firstInformationModel: anyNamed('firstInformationModel'),
            workInformationModel: anyNamed('workInformationModel')))
        .thenAnswer((_) async => []);

    await tester.tap(find.byKey(const Key('submitButton')));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsOneWidget);
    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();

    verifyNever(mockCustomNavigator.push(any));

    reset(mockCustomNavigator);
    reset(mockCategoryController);
    when(mockCategoryController.categoryVerifyController(
            clienteId: anyNamed('clienteId'),
            email: anyNamed('email'),
            firstInformationModel: anyNamed('firstInformationModel'),
            workInformationModel: anyNamed('workInformationModel')))
        .thenThrow(Exception('Error'));

    await tester.tap(find.byKey(const Key('submitButton')));
    await tester.pumpAndSettle();
    verifyNever(mockCustomNavigator.push(any));

    expect(find.byType(AlertDialog), findsOneWidget);
    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();
  });
}

class TestWebViewPlatform extends WebViewPlatform {
  @override
  PlatformNavigationDelegate createPlatformNavigationDelegate(
    PlatformNavigationDelegateCreationParams params,
  ) {
    return TestMockPlatformNavigationDelegate();
  }

  @override
  PlatformWebViewController createPlatformWebViewController(
    PlatformWebViewControllerCreationParams params,
  ) {
    return TestMockPlatformWebViewController();
  }

  @override
  PlatformWebViewWidget createPlatformWebViewWidget(
    PlatformWebViewWidgetCreationParams params,
  ) {
    return TestMockPlatformWebViewWidget(params);
  }
}

// STUBS/MOCKS

class TestMockPlatformNavigationDelegate extends MockPlatformNavigationDelegate
    with MockPlatformInterfaceMixin {}

class TestMockPlatformWebViewController extends MockPlatformWebViewController
    with MockPlatformInterfaceMixin {}

class TestMockPlatformWebViewWidget extends PlatformWebViewWidget
    with MockPlatformInterfaceMixin {
  TestMockPlatformWebViewWidget(PlatformWebViewWidgetCreationParams params)
      : super.implementation(params);

  @override
  Widget build(BuildContext context) {
    return const SizedBox(key: Key('FakeWebViewWidget'));
  }
}
