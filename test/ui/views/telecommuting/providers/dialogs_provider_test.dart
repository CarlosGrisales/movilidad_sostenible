import 'package:appimotion_plus/config/routers/app_router.dart';
import 'package:appimotion_plus/ui/views/telecommuting/dialogs/dialogs_telecommuting.dart';
import 'package:appimotion_plus/ui/views/telecommuting/providers/dialogs_telecommuting_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'dialogs_provider_test.mocks.dart';

class MockBuildContext extends Mock implements BuildContext {}

@GenerateMocks([NavigatorState, GlobalKey<NavigatorState>])
void main() {
  final mockNavigatorState = MockNavigatorState();
  final mockGlobalKey = MockGlobalKey<MockNavigatorState>();

  test('Init providers dialogs', () {
    final container = ProviderContainer(
      overrides: [navigatorKeyProvider.overrideWithValue(mockGlobalKey)],
    );

    when(mockNavigatorState.context).thenReturn(MockBuildContext());
    when(mockGlobalKey.currentContext).thenReturn(mockNavigatorState.context);

    expect(container.read(dialogsTelecommutingProvider),
        isA<DialogsTelecommuting>());
  });
}
