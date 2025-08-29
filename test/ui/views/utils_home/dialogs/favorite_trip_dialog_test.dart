import 'package:appimotion_plus/models/trips/favorite_place_model.dart';
import 'package:appimotion_plus/ui/views/utils_home/dialogs/favorite_trip_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MockFavoritePlaceNotifier
    extends StateNotifier<List<FavoritePlaceModel>> {
  MockFavoritePlaceNotifier() : super([]);

  Future<void> addFavoritePlace(FavoritePlaceModel place) async {
    state = [...state, place];
  }

  Future<void> updateFavoritePlace(String id, String name) async {
    state = state.map((place) {
      if (place.id == id) {
        return place.copyWith(namePlace: name);
      }
      return place;
    }).toList();
  }
}

void main() {
  late BuildContext testContext;

  Widget makeTestableWidget({Widget? child}) {
    return ProviderScope(
      child: MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) {
              testContext = context;
              return child ?? const SizedBox();
            },
          ),
        ),
      ),
    );
  }

  testWidgets('FavoriteTripDialog shows dialog correctly',
      (WidgetTester tester) async {
    final favoritePlace = FavoritePlaceModel(
      id: '1',
      namePlace: 'Test Place',
      latitude: 0.0,
      longitude: 0.0,
      addressDestination: '',
    );

    await tester.pumpWidget(makeTestableWidget(
      child: ElevatedButton(
        key: const Key('show_dialog_button'),
        onPressed: () {
          FavoriteTripDialog(context: testContext)
              .showFavoriteTrip(favoritePlace, true);
        },
        child: const Text('Show Dialog'),
      ),
    ));

    expect(find.byKey(const Key('show_dialog_button')), findsOneWidget);

    await tester.tap(find.byKey(const Key('show_dialog_button')));
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.byKey(const Key('cancel_button')), findsOneWidget);
    expect(find.byKey(const Key('accept_button')), findsOneWidget);

    await tester.tap(find.byKey(const Key('cancel_button')));
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsNothing);
  });

  testWidgets('FavoriteTripDialog updates favorite place correctly',
      (WidgetTester tester) async {
    final favoritePlace = FavoritePlaceModel(
      id: '1',
      namePlace: 'Test Place',
      latitude: 0.0,
      longitude: 0.0,
      addressDestination: '',
    );

    await tester.pumpWidget(makeTestableWidget(
      child: ElevatedButton(
        key: const Key('show_dialog_button'),
        onPressed: () {
          FavoriteTripDialog(context: testContext)
              .showFavoriteTrip(favoritePlace, false);
        },
        child: const Text('Show Dialog'),
      ),
    ));

    await tester.tap(find.byKey(const Key('show_dialog_button')));
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Updated Place');
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('accept_button')));
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsNothing);
  });
}
