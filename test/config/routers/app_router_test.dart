import 'package:appimotion_plus/config/routers/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'app_router_test.mocks.dart';

class MockNavigatorObserver extends Mock implements NavigatorObserver {}

class MockBuildContext extends Mock implements BuildContext {}

@GenerateMocks([NavigatorState, GlobalKey])
void main() {
  late ProviderContainer container;
  final mockNavigatorState = MockNavigatorState();
  final mockGlobalKey = MockGlobalKey<MockNavigatorState>();

  setUp(() {
    container = ProviderContainer();
  });

  tearDown(() {
    container.dispose();
  });

  test('navigatorKeyProvider returns a GlobalKey<NavigatorState>', () {
    final key = container.read(navigatorKeyProvider);
    expect(key, isA<GlobalKey<NavigatorState>>());
  });

  test('appRoutes is Map<String, WidgetBuilder>', () {
    final routes = appRoutes;
    expect(routes, isA<Map<String, WidgetBuilder>>());
    for (final key in routes.keys) {
      expect(routes[key], isA<WidgetBuilder>());
    }
  });

  test('customNavigatorProvider returns a CustomNavigator', () {
    final container = ProviderContainer(overrides: [
      navigatorKeyProvider.overrideWithValue(mockGlobalKey),
    ]);

    when(mockNavigatorState.context).thenReturn(MockBuildContext());
    when(mockGlobalKey.currentContext).thenReturn(mockNavigatorState.context);

    final customNavigator = container.read(customNavigatorProvider);
    expect(customNavigator, isA<CustomNavigator>());
  });

  group('CustomNavigator', () {
    late GlobalKey<NavigatorState> navigatorKey;
    late Widget testApp;
    late CustomNavigator customNavigator;

    setUp(() {
      navigatorKey = GlobalKey<NavigatorState>();
      testApp = ProviderScope(
        overrides: [
          navigatorKeyProvider.overrideWithValue(navigatorKey),
        ],
        child: MaterialApp(
          navigatorKey: navigatorKey,
          home: const Scaffold(body: Text('Home')),
        ),
      );
    });

    testWidgets('pop calls Navigator.pop', (tester) async {
      await tester.pumpWidget(testApp);
      customNavigator = CustomNavigator(navigatorKey.currentContext!);

      customNavigator.push(const Scaffold(body: Text('Second')));
      await tester.pumpAndSettle();

      expect(find.text('Second'), findsOneWidget);

      customNavigator.pop();
      await tester.pumpAndSettle();

      expect(find.text('Home'), findsOneWidget);
    });

    testWidgets('pushAndRemoveUntil navigates and removes all routes',
        (tester) async {
      await tester.pumpWidget(MaterialApp(
        navigatorKey: navigatorKey,
        routes: {
          '/': (context) => const Scaffold(body: Text('Home')),
          '/second': (context) => const Scaffold(body: Text('Second')),
        },
      ));
      customNavigator = CustomNavigator(navigatorKey.currentContext!);

      customNavigator.pushNamed('/second');
      await tester.pumpAndSettle();
      expect(find.text('Second'), findsOneWidget);

      customNavigator.pushAndRemoveUntil(const Scaffold(body: Text('Home')));
      await tester.pumpAndSettle();
      expect(find.text('Home'), findsOneWidget);
      customNavigator.pushReplacementNamed('/second');
      await tester.pumpAndSettle();
      expect(find.text('Second'), findsOneWidget);
      expect(find.text('Home'), findsNothing);
    });

    testWidgets('push pushes a new page', (tester) async {
      await tester.pumpWidget(testApp);
      customNavigator = CustomNavigator(navigatorKey.currentContext!);

      customNavigator.push(const Scaffold(body: Text('Pushed')));
      await tester.pumpAndSettle();

      expect(find.text('Pushed'), findsOneWidget);
    });

    testWidgets('replace replaces the current page', (tester) async {
      await tester.pumpWidget(testApp);
      customNavigator = CustomNavigator(navigatorKey.currentContext!);

      customNavigator.replace(const Scaffold(body: Text('Replaced')));
      await tester.pumpAndSettle();

      expect(find.text('Replaced'), findsOneWidget);
      expect(find.text('Home'), findsNothing);
    });

    testWidgets('pushReplacement replaces the current page', (tester) async {
      await tester.pumpWidget(testApp);
      customNavigator = CustomNavigator(navigatorKey.currentContext!);

      customNavigator
          .pushReplacement(const Scaffold(body: Text('PushReplacement')));
      await tester.pumpAndSettle();

      expect(find.text('PushReplacement'), findsOneWidget);
      expect(find.text('Home'), findsNothing);
    });
  });
}
