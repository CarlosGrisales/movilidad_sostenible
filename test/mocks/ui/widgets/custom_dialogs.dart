import 'package:appimotion_plus/ui/views/points/dialogs/redeem_points_dialog.dart';
import 'package:appimotion_plus/ui/views/telecommuting/dialogs/dialogs_telecommuting.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_dialogs.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_progress_dialog.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_session_dialogs.dart';

import 'custom_dialogs.mocks.dart';
import 'package:mockito/annotations.dart';

@GenerateMocks([
  CustomDialogs,
  CustomSessionDialogs,
  CustomProgressDialog,
  RedeemPointsDialog,
  DialogsTelecommuting
])
sealed class CustomDialogsTesting {
  static final customDialogsProvider = MockCustomDialogs();
  static final customSessionDialogsProvider = MockCustomSessionDialogs();
  static final customProgressDialogProvider = MockCustomProgressDialog();
  static final redeemPointsDialogProvider = MockRedeemPointsDialog();
  static final dialogsTelecommutingProvider = MockDialogsTelecommuting();
}
