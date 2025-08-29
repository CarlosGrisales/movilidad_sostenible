import 'package:appimotion_plus/config/providers/firebase_notifications_provider.dart';
import 'package:appimotion_plus/models/entities/notifications/push_message.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging_platform_interface/firebase_messaging_platform_interface.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import '../../init_data.dart';
import '../../mocks/config/firebase/firebase_notifications_provider_mock.dart';

void main() {
  setUp(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    setupFirebaseMessagingMocks();
    FirebaseMessagingPlatform.instance = kMockMessagingPlatform;
    await Firebase.initializeApp();

    when(kMockMessagingPlatform.getNotificationSettings())
        .thenAnswer((_) async => const NotificationSettings(
              authorizationStatus: AuthorizationStatus.authorized,
              alert: AppleNotificationSetting.notSupported,
              badge: AppleNotificationSetting.notSupported,
              criticalAlert: AppleNotificationSetting.notSupported,
              carPlay: AppleNotificationSetting.notSupported,
              lockScreen: AppleNotificationSetting.notSupported,
              notificationCenter: AppleNotificationSetting.notSupported,
              sound: AppleNotificationSetting.notSupported,
              announcement: AppleNotificationSetting.notSupported,
              showPreviews: AppleShowPreviewSetting.never,
              timeSensitive: AppleNotificationSetting.notSupported,
              providesAppNotificationSettings:
                  AppleNotificationSetting.notSupported,
            ));
    iniDataTest({'firebaseToken': ''});
  });

  test('initial state is correct', () {
    final container = ProviderContainer();
    expect(container.read(notificationsProvider), isA<NotificationsState>());
    expect(container.read(notificationsProvider.notifier),
        isA<NotificationsNotifier>());
  });

  group('handleRemoteMessage', () {
    test('notification is null', () async {
      const message = RemoteMessage(
        data: {'key': 'value'},
      );

      final container = ProviderContainer();
      container
          .read(notificationsProvider.notifier)
          .handleRemoteMessage(message);
      expect(container.read(notificationsProvider).notifications, isEmpty);
    });

    test('notification is not null', () async {
      const message = RemoteMessage(
        messageId: 'message-id',
        data: {'key': 'value'},
        notification: RemoteNotification(
          title: 'Test Title',
          body: 'Test Body',
        ),
      );

      final container = ProviderContainer();
      container
          .read(notificationsProvider.notifier)
          .handleRemoteMessage(message);
      expect(container.read(notificationsProvider).notifications, isNotEmpty);
      expect(
        container.read(notificationsProvider).notifications.first.title,
        'Test Title',
      );
      expect(
        container.read(notificationsProvider.notifier).getMessageById(
              'message-id',
            ),
        isA<PushMessage>(),
      );
    });

    test('notification is not null platform android', () async {
      const message = RemoteMessage(
        messageId: 'message-id',
        data: {'key': 'value'},
        notification: RemoteNotification(
          title: 'Test Title',
          body: 'Test Body',
        ),
      );

      final container = ProviderContainer(overrides: [
        notificationsProvider.overrideWith(
            (ref) => NotificationsNotifier(isPlatformAndroid: true))
      ]);
      container
          .read(notificationsProvider.notifier)
          .handleRemoteMessage(message);
      expect(container.read(notificationsProvider).notifications, isNotEmpty);
      expect(
        container.read(notificationsProvider).notifications.first.title,
        'Test Title',
      );
      expect(
        container.read(notificationsProvider.notifier).getMessageById(
              'message-id',
            ),
        isA<PushMessage>(),
      );
    });
  });

  group('requestPermissions', () {
    test('request permissions', () async {
      final container = ProviderContainer();
      when(kMockMessagingPlatform.requestPermission(
        alert: anyNamed('alert'),
        criticalAlert: anyNamed('criticalAlert'),
        badge: anyNamed('badge'),
        sound: anyNamed('sound'),
      )).thenAnswer((_) async => const NotificationSettings(
            authorizationStatus: AuthorizationStatus.authorized,
            alert: AppleNotificationSetting.notSupported,
            badge: AppleNotificationSetting.notSupported,
            criticalAlert: AppleNotificationSetting.notSupported,
            carPlay: AppleNotificationSetting.notSupported,
            lockScreen: AppleNotificationSetting.notSupported,
            notificationCenter: AppleNotificationSetting.notSupported,
            sound: AppleNotificationSetting.notSupported,
            announcement: AppleNotificationSetting.notSupported,
            showPreviews: AppleShowPreviewSetting.never,
            timeSensitive: AppleNotificationSetting.notSupported,
            providesAppNotificationSettings:
                AppleNotificationSetting.notSupported,
          ));
      container.read(notificationsProvider.notifier).requestPermission();
      await Future.delayed(const Duration(seconds: 1));
      expect(container.read(notificationsProvider).status,
          AuthorizationStatus.authorized);
    });
  });
}
