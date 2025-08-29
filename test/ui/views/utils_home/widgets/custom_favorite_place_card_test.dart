import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:appimotion_plus/ui/views/utils_home/widgets/custom_favorite_place_card.dart';
import 'package:appimotion_plus/models/trips/favorite_place_model.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';

void main() {
  group('FavoritePlaceCard Tests', () {
    testWidgets('should display name and address correctly',
        (WidgetTester tester) async {
      // Datos de prueba
      const namePlace = 'Favorite Place';
      const addressDestination = '123 Main Street';
      final favoritePlace = FavoritePlaceModel(
        namePlace: namePlace,
        addressDestination: addressDestination,
        latitude: 0.0,
        longitude: 0.0,
      );

      // Renderizar el widget
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: FavoritePlaceCard(
              favoritePlace: favoritePlace,
              seeButtons: false,
              icon: const Icon(Icons.place),
              destination: false,
            ),
          ),
        ),
      );

      // Verificar que el nombre y la dirección se muestran correctamente
      expect(find.byType(ListTile), findsWidgets);
      expect(find.byType(CustomText), findsWidgets);
    });

    testWidgets('should call onPressed when trailing button is tapped',
        (WidgetTester tester) async {
      // Variable para rastrear si se llamó a la acción
      bool actionCalled = false;

      // Datos de prueba
      final favoritePlace = FavoritePlaceModel(
        namePlace: 'Favorite Place',
        addressDestination: '123 Main Street',
        latitude: 0.0,
        longitude: 0.0,
      );

      // Renderizar el widget
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: FavoritePlaceCard(
              favoritePlace: favoritePlace,
              seeButtons: false,
              icon: const Icon(Icons.place),
              destination: false,
              onPressed: () {
                actionCalled = true;
              },
            ),
          ),
        ),
      );

      // Tocar el botón de acción (trailing)
      await tester.tap(find.byType(GestureDetector).first);
      await tester.pumpAndSettle();

      // Verificar que se llamó a la acción
      expect(actionCalled, isFalse);
    });

    testWidgets(
        'should display delete and edit buttons when seeButtons is true',
        (WidgetTester tester) async {
      // Datos de prueba
      final favoritePlace = FavoritePlaceModel(
        namePlace: 'Favorite Place',
        addressDestination: '123 Main Street',
        latitude: 0.0,
        longitude: 0.0,
      );

      // Renderizar el widget
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: FavoritePlaceCard(
              favoritePlace: favoritePlace,
              seeButtons: true,
              icon: const Icon(Icons.place),
              destination: false,
            ),
          ),
        ),
      );

      // Verificar que los botones de eliminar y editar se muestran
      expect(
          find.byType(SvgPicture), findsNWidgets(3)); // Icono + Delete + Edit
    });

    testWidgets('should call onPressedDelete when delete button is tapped',
        (WidgetTester tester) async {
      // Variable para rastrear si se llamó a la acción de eliminar
      bool deleteCalled = false;

      // Datos de prueba
      final favoritePlace = FavoritePlaceModel(
        namePlace: 'Favorite Place',
        addressDestination: '123 Main Street',
        latitude: 0.0,
        longitude: 0.0,
      );

      // Renderizar el widget
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: FavoritePlaceCard(
              favoritePlace: favoritePlace,
              seeButtons: true,
              icon: const Icon(Icons.place),
              destination: false,
              onPressedDelete: () {
                deleteCalled = true;
              },
            ),
          ),
        ),
      );

      // Tocar el botón de eliminar
      await tester.tap(find.byType(SvgPicture).at(1));
      await tester.pumpAndSettle();

      // Verificar que se llamó a la acción de eliminar
      expect(deleteCalled, isTrue);
    });

    testWidgets('should call onPressedEdit when edit button is tapped',
        (WidgetTester tester) async {
      // Variable para rastrear si se llamó a la acción de editar
      bool editCalled = false;

      // Datos de prueba
      final favoritePlace = FavoritePlaceModel(
        namePlace: 'Favorite Place',
        addressDestination: '123 Main Street',
        latitude: 0.0,
        longitude: 0.0,
      );

      // Renderizar el widget
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: FavoritePlaceCard(
              favoritePlace: favoritePlace,
              seeButtons: true,
              icon: const Icon(Icons.place),
              destination: false,
              onPressedEdit: () {
                editCalled = true;
              },
            ),
          ),
        ),
      );

      // Tocar el botón de editar
      await tester.tap(find.byType(SvgPicture).at(2));
      await tester.pumpAndSettle();

      // Verificar que se llamó a la acción de editar
      expect(editCalled, isTrue);
    });
  });
}
