import 'package:appimotion_plus/config/firebase/firebase_options.dart';
import 'package:firebase_messaging_platform_interface/firebase_messaging_platform_interface.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../mocks/config/firebase/firebase_notifications_provider_mock.dart';

void main() {
  setUp(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    setupFirebaseMessagingMocks();
    FirebaseMessagingPlatform.instance = kMockMessagingPlatform;
  });

  tearDown(() {
    debugDefaultTargetPlatformOverride = null;
  });

  test('currentPlatform android', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    expect(
      DefaultFirebaseOptions.currentPlatform,
      DefaultFirebaseOptions.android,
    );
  });

  test('currentPlatform iOS', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    expect(
      DefaultFirebaseOptions.currentPlatform,
      DefaultFirebaseOptions.ios,
    );
  });

  test('currentPlatform macOS', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    expect(
      () => DefaultFirebaseOptions.currentPlatform,
      throwsUnsupportedError,
    );
  });

  test('currentPlatform windows', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    expect(
      () => DefaultFirebaseOptions.currentPlatform,
      throwsUnsupportedError,
    );
  });

  test('currentPlatform linux', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.linux;
    expect(
      () => DefaultFirebaseOptions.currentPlatform,
      throwsUnsupportedError,
    );
  });

  test('currentPlatform default', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.fuchsia;
    expect(
      () => DefaultFirebaseOptions.currentPlatform,
      throwsUnsupportedError,
    );
  });
}
