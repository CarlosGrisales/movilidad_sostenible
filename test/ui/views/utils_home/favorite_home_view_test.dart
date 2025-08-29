import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/controllers/manegement/category_controller.dart';
import 'package:appimotion_plus/controllers/preferences/user_data_prefs.dart';
import 'package:appimotion_plus/ui/providers/location/location_provider.dart';
import 'package:appimotion_plus/ui/providers/utils_home/favorite_place_provider.dart';
import 'package:appimotion_plus/ui/views/utils_home/favorite_home_view.dart';
import 'package:appimotion_plus/ui/widgets/full_screen_loader.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'favorite_home_view_test.mocks.dart';

@GenerateMocks([
  CategoryController,
  UserDataPrefs,
  LocationProvider,
  FavoritePlaceProvider,
])
void main() {
  late MockCategoryController mockCategoryController;
  late MockUserDataPrefs mockUserDataPrefs;
  late MockLocationProvider mockLocationProvider;
  late MockFavoritePlaceProvider mockFavoritePlaceProvider;

  setUp(() {
    mockCategoryController = MockCategoryController();
    mockUserDataPrefs = MockUserDataPrefs();
    mockLocationProvider = MockLocationProvider();
    mockFavoritePlaceProvider = MockFavoritePlaceProvider();
  });

  Widget appMock({Widget? child}) {
    return ProviderScope(
      overrides: [
        categoryControllerProvider.overrideWithValue(mockCategoryController),
        locationProvider.overrideWithValue(mockLocationProvider),
        favoritePlaceProvider.overrideWithValue(mockFavoritePlaceProvider),
      ],
      child: MaterialApp(
        title: 'Appimotion Plus',
        locale: const Locale('en'),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        home: child ?? const FavoriteHomeView(),
      ),
    );
  }

  group('FavoriteHomeView Tests', () {
    testWidgets('should display loading indicator when suggestions are loading',
        (WidgetTester tester) async {
      // Configurar el mock para simular el estado de carga
      when(mockFavoritePlaceProvider.state).thenReturn(
        FavoritePlaceProviderState(
          isLoading: true,
          listFavorite: [],
        ),
      );

      // Renderizar la vista
      await tester.pumpWidget(appMock());

      // Verificar que se muestra el indicador de carga
      expect(find.byType(FullScreenLoader), findsOneWidget);
    });

    testWidgets('should display favorite places list when data is available',
        (WidgetTester tester) async {
      // Configurar el mock para simular datos de lugares favoritos
      when(mockFavoritePlaceProvider.state).thenReturn(
        FavoritePlaceProviderState(
          isLoading: false,
          listFavorite: [
            FavoritePlaceModel(
              id: '1',
              namePlace: 'Home',
              addressDestination: '123 Main Street',
              latitude: 10.0,
              longitude: 20.0,
            ),
          ],
        ),
      );

      // Renderizar la vista
      await tester.pumpWidget(appMock());

      // Verificar que se muestra la lista de lugares favoritos
      expect(find.text('Home'), findsOneWidget);
      expect(find.text('123 Main Street'), findsOneWidget);
    });

    testWidgets('should display search suggestions when searching',
        (WidgetTester tester) async {
      // Configurar el mock para simular resultados de búsqueda
      when(mockFavoritePlaceProvider.state).thenReturn(
        FavoritePlaceProviderState(
          isLoading: false,
          listFavorite: [],
        ),
      );

      // Renderizar la vista
      await tester.pumpWidget(appMock());

      // Simular entrada de texto en el campo de búsqueda
      await tester.enterText(
          find.byType(SearchPlaceTextField), 'Test Location');
      await tester.pump();

      // Verificar que se muestran las sugerencias de búsqueda
      expect(find.text('Test Location'), findsOneWidget);
    });
  });
}
