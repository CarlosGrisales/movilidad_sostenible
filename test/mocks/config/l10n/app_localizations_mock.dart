// ignore_for_file: non_constant_identifier_names

import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:mockito/mockito.dart';

class MockAppLocalizations extends Mock implements AppLocalizations {
  @override
  String get tripdeleted => 'Trip deleted successfully';

  @override
  String get somethingWentWrong =>
      'Something went wrong, please try again later.';
  @override
  String get servererror => 'Server error, please try again later.';

  @override
  String get errorEndingTrip => 'Error ending trip, please try again later.';

  @override
  String get award_controller_dialog_view_title_text =>
      'Award Redeem Confirmation';
  @override
  String get user_configuration_controller_code_send_text =>
      'Verification code sent successfully';

  @override
  String get errorMessage => 'Error occurred, please try again later.';

  @override
  String get user_controller_delete_account_title =>
      'Delete Account Confirmation';
  @override
  String get user_controller_delete_account_description =>
      'Are you sure you want to delete your account? This action cannot be undone.';
  @override
  String get theuserwassuccessfullyedited =>
      'The user was successfully edited.';

  @override
  String get successfuledition => 'Successfully edited.';

  @override
  String get zones_controller_dialog_error_description_text =>
      'An error occurred while trying to fetch the zones. Please try again later.';
  @override
  String get zones_controller_dialog_error_title_text => 'Error fetching zones';
}
