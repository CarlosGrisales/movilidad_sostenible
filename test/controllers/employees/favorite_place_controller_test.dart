import 'dart:convert';

import 'package:appimotion_plus/config/providers/app_localizations_provider.dart';
import 'package:appimotion_plus/controllers/employees/favorite_place_controller.dart';
import 'package:appimotion_plus/models/trips/favorite_place_model.dart';
import 'package:appimotion_plus/services/employes/favorite_place_service.dart';
import 'package:appimotion_plus/ui/widgets/providers/dialgos_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import '../../mocks/config/l10n/app_localizations_mock.dart';
import '../../mocks/ui/widgets/custom_dialogs.dart';
import 'favorite_place_controller_test.mocks.dart';

@GenerateMocks([FavoritePlaceService])
void main() {
  late FavoritePlaceController favoritePlaceController;
  final customDialogs = CustomDialogsTesting.customDialogsProvider;
  final customSessionDialogs =
      CustomDialogsTesting.customSessionDialogsProvider;
  final customProgressDialog =
      CustomDialogsTesting.customProgressDialogProvider;
  final appLocalizations = MockAppLocalizations();
  final favoritePlaceService = MockFavoritePlaceService();

  setUp(() {
    when(customProgressDialog.show()).thenAnswer((_) {});
    when(customProgressDialog.dissmiss()).thenAnswer((_) {});
    when(customSessionDialogs.showSessionExpiredDialog()).thenAnswer((_) {});
    when(customDialogs.approvedAlert(description: anyNamed('description')))
        .thenAnswer((_) {});
    when(customDialogs.errorAlert(
            title: anyNamed('title'), description: anyNamed('description')))
        .thenAnswer((_) {});
    favoritePlaceController = FavoritePlaceController(
      favoritePlaceService,
      customDialogs,
      customSessionDialogs,
      customProgressDialog,
    );
  });
  tearDownAll(() {
    reset(customProgressDialog);
    reset(customDialogs);
    reset(customSessionDialogs);
    reset(appLocalizations);
  });
  test('init provider', () {
    final container = ProviderContainer(overrides: [
      customDialogsProvider.overrideWithValue(customDialogs),
      customSessionDialogsProvider.overrideWithValue(customSessionDialogs),
      customProgressDialogProvider.overrideWithValue(customProgressDialog),
      appLocalizationsProvider.overrideWithValue(appLocalizations)
    ]);

    expect(
      container.read(favoritePlaceControllerProvider),
      isA<FavoritePlaceController>(),
    );
  });

  group('addFavoritePlaceController', () {
    final favoritePlace = FavoritePlaceModel(
        addressDestination: '123 Main St',
        latitude: 37.7749,
        longitude: -122.4194,
        namePlace: 'Test Place',
        id: '12345');
    test('should return id when successful', () async {
      const expectedId = '12345';

      when(favoritePlaceService.addFavoritePlaceService(favoritePlace))
          .thenAnswer((_) async => Response('{"data": "$expectedId"}', 200));

      final result = await favoritePlaceController
          .addFavoritePlaceController(favoritePlace);

      expect(result, expectedId);
      verify(customDialogs.approvedAlert(
        title: anyNamed('title'),
        description: anyNamed('description'),
      )).called(1);
    });

    test('should show empty dialog on failure', () async {
      when(favoritePlaceService.addFavoritePlaceService(favoritePlace))
          .thenAnswer((_) async =>
              Response('{"message": "Error adding favorite place"}', 400));

      final response = await favoritePlaceController
          .addFavoritePlaceController(favoritePlace);
      expect(response, isEmpty);
      verify(customDialogs.errorAlert(
        title: "¡Ups!",
        description: anyNamed('description'),
      )).called(1);
    });

    test('should show error dialog on failure', () async {
      when(favoritePlaceService.addFavoritePlaceService(favoritePlace))
          .thenThrow(Exception('Network error'));

      final response = await favoritePlaceController
          .addFavoritePlaceController(favoritePlace);
      expect(response, isEmpty);
    });
  });

  group('updateFavoritePlace', () {
    const favoritePlaceId = '12345';
    const updatedName = 'Updated Place';

    test('should return true when successful', () async {
      when(favoritePlaceService.updateFavoritePlaceService(
              favoritePlaceId, updatedName))
          .thenAnswer((_) async => Response('{"message": "Success"}', 200));

      final result = await favoritePlaceController
          .updateFavoritePlaceController(favoritePlaceId, updatedName);

      expect(result, isTrue);
    });

    test('should show error dialog when failed', () async {
      when(favoritePlaceService.updateFavoritePlaceService(
              favoritePlaceId, updatedName))
          .thenAnswer((_) async =>
              Response('{"Message": "Error updating favorite place"}', 400));

      final result = await favoritePlaceController
          .updateFavoritePlaceController(favoritePlaceId, updatedName);

      expect(result, isFalse);
      verify(customDialogs.errorAlert(
        title: '¡Ups!',
        description: "Error updating favorite place",
      )).called(1);
    });

    test('should handle exceptions', () async {
      when(favoritePlaceService.updateFavoritePlaceService(
              favoritePlaceId, updatedName))
          .thenThrow(Exception('Network error'));

      final result = await favoritePlaceController
          .updateFavoritePlaceController(favoritePlaceId, updatedName);

      expect(result, isFalse);
    });
  });

  group('deleteFavoritePlaceController', () {
    const favoritePlaceId = '12345';

    test('should return true when successful', () async {
      when(favoritePlaceService.deleteFavoritePlaceService(favoritePlaceId))
          .thenAnswer((_) async => Response('{"message": "Success"}', 200));

      final result = await favoritePlaceController
          .deleteFavoritePlaceController([], favoritePlaceId);

      expect(result, isTrue);
      verify(customDialogs.approvedAlert(
        description: anyNamed('description'),
      )).called(1);
    });

    test('should show error dialog when failed', () async {
      when(favoritePlaceService.deleteFavoritePlaceService(favoritePlaceId))
          .thenAnswer((_) async =>
              Response('{"Message": "Error deleting favorite place"}', 400));

      final result = await favoritePlaceController
          .deleteFavoritePlaceController([], favoritePlaceId);

      expect(result, isFalse);
      verify(customDialogs.errorAlert(
        title: '¡Ups!',
        description: "Error deleting favorite place",
      )).called(1);
    });

    test('should handle exceptions', () async {
      when(favoritePlaceService.deleteFavoritePlaceService(favoritePlaceId))
          .thenThrow(Exception('Network error'));

      final result = await favoritePlaceController
          .deleteFavoritePlaceController([], favoritePlaceId);

      expect(result, isFalse);
    });
  });

  group('getFavoritePlaceController', () {
    final data = {
      "Message": "Success",
      "data": [
        {
          "id": "123",
          "latitude": 10.5,
          "longitude": 20.7,
          "addressDestination": "123 Main St",
          "namePlace": "Home",
        }
      ]
    };
    test('should return a list of favorite places when successful', () async {
      when(favoritePlaceService.getFavoritePlaceService())
          .thenAnswer((_) async => Response(jsonEncode(data), 200));

      final result = await favoritePlaceController.getFavoritePlaceController();

      expect(result, isA<List<FavoritePlaceModel>>());
    });

    test('should show error dialog when Unauthorized  ', () async {
      when(favoritePlaceService.getFavoritePlaceService()).thenAnswer(
          (_) async => Response('{"Message": "Unauthorized"}', 401));

      final result = await favoritePlaceController.getFavoritePlaceController();

      expect(result, isEmpty);
      verify(customSessionDialogs.showSessionExpiredDialog()).called(1);
    });

    test('should show error dialog when failed', () async {
      when(favoritePlaceService.getFavoritePlaceService()).thenAnswer(
          (_) async =>
              Response('{"Message": "Error fetching favorite places"}', 400));

      final result = await favoritePlaceController.getFavoritePlaceController();

      expect(result, isEmpty);
      verify(customDialogs.errorAlert(
        title: '¡Ups!',
        description: "Error fetching favorite places",
      )).called(1);
    });

    test('should handle exceptions', () async {
      when(favoritePlaceService.getFavoritePlaceService())
          .thenThrow(Exception('Network error'));

      final result = await favoritePlaceController.getFavoritePlaceController();

      expect(result, isEmpty);
    });
  });
}
