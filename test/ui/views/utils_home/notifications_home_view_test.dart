import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/config/routers/app_router.dart';
import 'package:appimotion_plus/ui/views/telecommuting/remote_work.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:appimotion_plus/controllers/notification/notification_contoller.dart';
import 'package:appimotion_plus/models/notification/notification_model.dart';
import 'package:appimotion_plus/ui/views/utils_home/notifications_home_view.dart';

import 'notifications_home_view_test.mocks.dart';

@GenerateMocks([NotificationsController, CustomNavigator])
void main() {
  final mockNotificationsController = MockNotificationsController();
  final mockNavigator = MockCustomNavigator();

  const channel = MethodChannel('flutter_timezone');

  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      channel,
      (methodCall) async =>
          methodCall.method == 'getLocalTimezone' ? '42' : null,
    );
  });

  tearDown(() {
    reset(mockNotificationsController);
    reset(mockNavigator);
  });

  Widget appMock({Widget? child}) {
    return ProviderScope(
      overrides: [
        notificationsControllerProvider.overrideWithValue(
          mockNotificationsController,
        ),
      ],
      child: MaterialApp(
        title: 'Appimotion Plus',
        locale: const Locale('en'),
        navigatorKey: GlobalKey<NavigatorState>(), // Ajuste para evitar errores
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        theme: ThemeData(
          primarySwatch: Colors.blue,
          textTheme: ThemeData.light().textTheme,
        ),
        home: child ?? const NotificationstHomeView(),
      ),
    );
  }

  group('NotificationstHomeView Tests', () {
    testWidgets('should display a list of notifications',
        (WidgetTester tester) async {
      // Mock de notificaciones
      final mockNotifications = [
        NotificationData(
          id: '1',
          header: Header(title: 'Test Notification 1', subtitle: 'Subtitle 1'),
          body: Body(content: 'This is a test notification.'),
          statusNotification: 'Unread',
          detail: Detail(type: 1, typeNotification: 'Regular'),
        ),
        NotificationData(
          id: '2',
          header: Header(title: 'Test Notification 2', subtitle: 'Subtitle 2'),
          body: Body(content: 'Another test notification.'),
          statusNotification: 'Read',
          detail: Detail(type: 2, typeNotification: 'Telecommuting'),
        ),
      ];

      // Configurar el mock para devolver las notificaciones
      when(mockNotificationsController.fetchNotifications())
          .thenAnswer((_) async => mockNotifications);

      // Renderizar la vista
      await tester.pumpWidget(appMock());

      // Esperar a que se carguen las notificaciones
      await tester.pumpAndSettle();

      // Verificar que las notificaciones se muestran en la lista
      expect(find.text('Test Notification 1'), findsOneWidget);
      expect(find.text('This is a test notification.'), findsOneWidget);
      expect(find.text('Test Notification 2'), findsOneWidget);
      expect(find.text('Another test notification.'), findsOneWidget);
    });

    testWidgets('should navigate to the correct screen on notification action',
        (WidgetTester tester) async {
      // Mock de notificaciones
      final mockNotifications = [
        NotificationData(
          id: '1',
          header: Header(title: 'Test Notification'),
          body: Body(content: 'This is a test notification.'),
          statusNotification: 'Unread',
          detail: Detail(type: 2, typeNotification: 'Telecommuting'),
        ),
      ];

      // Configurar el mock para devolver las notificaciones
      when(mockNotificationsController.fetchNotifications())
          .thenAnswer((_) async => mockNotifications);

      // Renderizar la vista
      await tester.pumpWidget(appMock());

      // Esperar a que se carguen las notificaciones
      await tester.pumpAndSettle();

      // Tocar la notificación
      await tester.tap(find.text('Test Notification'));
      await tester.pumpAndSettle();

      // Verificar que se navega a la pantalla correcta
      expect(find.byType(RemoteWork), findsOneWidget);
    });

    testWidgets('should display an empty state when there are no notifications',
        (WidgetTester tester) async {
      // Configurar el mock para devolver una lista vacía
      when(mockNotificationsController.fetchNotifications())
          .thenAnswer((_) async => []);

      // Renderizar la vista
      await tester.pumpWidget(appMock());

      // Esperar a que se carguen las notificaciones
      await tester.pumpAndSettle();

      // Verificar que se muestra un estado vacío
      expect(find.text('No notifications available'), findsOneWidget);
    });
  });
}
