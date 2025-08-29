import 'package:appimotion_plus/config/firebase/firebase_messaging_handler.dart';
import 'package:firebase_messaging_platform_interface/firebase_messaging_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../mocks/config/firebase/firebase_notifications_provider_mock.dart';

void main() {
  setUp(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    setupFirebaseMessagingMocks();
    FirebaseMessagingPlatform.instance = kMockMessagingPlatform;
  });

  test('initial state is correct', () async {
    await firebaseMessagingBackgroundHandler(
        const RemoteMessage(messageId: '1'));
  });
}
