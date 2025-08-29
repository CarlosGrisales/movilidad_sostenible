// ignore_for_file: non_constant_identifier_names

import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class TestLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const TestLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return FakeAppLocalizations();
  }

  @override
  bool shouldReload(covariant LocalizationsDelegate<AppLocalizations> old) =>
      false;
}

class FakeAppLocalizations implements AppLocalizations {
  @override
  // TODO: implement editprofile
  String get editprofile => throw UnimplementedError();
  @override
  // TODO: implement accept
  String get accept => throw UnimplementedError();

  @override
  // TODO: implement accepted
  String get accepted => throw UnimplementedError();

  @override
  // TODO: implement access
  String get access => throw UnimplementedError();

  @override
  // TODO: implement account_and_privacy_english_language
  String get account_and_privacy_english_language => throw UnimplementedError();

  @override
  // TODO: implement account_and_privacy_spanish_language
  String get account_and_privacy_spanish_language => throw UnimplementedError();

  @override
  // TODO: implement accountinformation
  String get accountinformation => throw UnimplementedError();

  @override
  // TODO: implement accountprivacy
  String get accountprivacy => throw UnimplementedError();

  @override
  // TODO: implement accumulated
  String get accumulated => throw UnimplementedError();

  @override
  // TODO: implement accumulatedpoints
  String get accumulatedpoints => throw UnimplementedError();

  @override
  // TODO: implement accuracy_of_information_clause
  String get accuracy_of_information_clause => throw UnimplementedError();

  @override
  // TODO: implement active
  String get active => throw UnimplementedError();

  @override
  // TODO: implement activetelework
  String get activetelework => throw UnimplementedError();

  @override
  // TODO: implement activity
  String get activity => throw UnimplementedError();

  @override
  // TODO: implement additional
  String get additional => throw UnimplementedError();

  @override
  // TODO: implement additional_content1
  String get additional_content1 => throw UnimplementedError();

  @override
  // TODO: implement additional_content2
  String get additional_content2 => throw UnimplementedError();

  @override
  // TODO: implement address
  String get address => throw UnimplementedError();

  @override
  // TODO: implement addsanothervehicle
  String get addsanothervehicle => throw UnimplementedError();

  @override
  // TODO: implement agender
  String get agender => throw UnimplementedError();

  @override
  // TODO: implement ambassadors
  String get ambassadors => throw UnimplementedError();

  @override
  // TODO: implement ambassadorssubtitle
  String get ambassadorssubtitle => throw UnimplementedError();

  @override
  // TODO: implement appimotionAccount
  String get appimotionAccount => throw UnimplementedError();

  @override
  // TODO: implement areyousure
  String get areyousure => throw UnimplementedError();

  @override
  // TODO: implement areyousureyouwanttodeletethetrip
  String get areyousureyouwanttodeletethetrip => throw UnimplementedError();

  @override
  // TODO: implement arrive
  String get arrive => throw UnimplementedError();

  @override
  // TODO: implement atpendingrequests
  String get atpendingrequests => throw UnimplementedError();

  @override
  // TODO: implement atpendingrequeststele
  String get atpendingrequeststele => throw UnimplementedError();

  @override
  // TODO: implement atthemomentyoudonthaveanypendingtrips
  String get atthemomentyoudonthaveanypendingtrips =>
      throw UnimplementedError();

  @override
  // TODO: implement authorization_validity
  String get authorization_validity => throw UnimplementedError();

  @override
  // TODO: implement availableslots
  String get availableslots => throw UnimplementedError();

  @override
  // TODO: implement award_controller_dialog_view_title_text
  String get award_controller_dialog_view_title_text =>
      throw UnimplementedError();

  @override
  // TODO: implement back
  String get back => throw UnimplementedError();

  @override
  // TODO: implement badRequest
  String get badRequest => throw UnimplementedError();

  @override
  // TODO: implement begin
  String get begin => throw UnimplementedError();

  @override
  // TODO: implement birthdatealert
  String get birthdatealert => throw UnimplementedError();

  @override
  // TODO: implement birthdatealert2
  String get birthdatealert2 => throw UnimplementedError();

  @override
  // TODO: implement businessRoute
  String get businessRoute => throw UnimplementedError();

  @override
  // TODO: implement bussinesEmail
  String get bussinesEmail => throw UnimplementedError();

  @override
  // TODO: implement campaign_details_view_button_redeem_text
  String get campaign_details_view_button_redeem_text =>
      throw UnimplementedError();

  @override
  // TODO: implement cancel
  String get cancel => throw UnimplementedError();

  @override
  // TODO: implement cancellation_policy1
  String get cancellation_policy1 => throw UnimplementedError();

  @override
  // TODO: implement cancellation_policy2
  String get cancellation_policy2 => throw UnimplementedError();

  @override
  // TODO: implement cancelreservation
  String get cancelreservation => throw UnimplementedError();

  @override
  // TODO: implement carpooling
  String get carpooling => throw UnimplementedError();

  @override
  // TODO: implement cellphone
  String get cellphone => throw UnimplementedError();

  @override
  // TODO: implement checklocations
  String get checklocations => throw UnimplementedError();

  @override
  // TODO: implement choosethevehicleyouwillusetoday
  String get choosethevehicleyouwillusetoday => throw UnimplementedError();

  @override
  // TODO: implement close
  String get close => throw UnimplementedError();

  @override
  // TODO: implement commitments_and_obligations1
  String get commitments_and_obligations1 => throw UnimplementedError();

  @override
  // TODO: implement commitments_and_obligations2
  String get commitments_and_obligations2 => throw UnimplementedError();

  @override
  // TODO: implement commitments_and_obligations3
  String get commitments_and_obligations3 => throw UnimplementedError();

  @override
  // TODO: implement commitments_and_obligations_header
  String get commitments_and_obligations_header => throw UnimplementedError();

  @override
  // TODO: implement companybus
  String get companybus => throw UnimplementedError();

  @override
  // TODO: implement compliance_with_law
  String get compliance_with_law => throw UnimplementedError();

  @override
  // TODO: implement confirmation
  String get confirmation => throw UnimplementedError();

  @override
  // TODO: implement contact_information
  String get contact_information => throw UnimplementedError();

  @override
  // TODO: implement custom_body_card_bus_list_slots_available_text
  String get custom_body_card_bus_list_slots_available_text =>
      throw UnimplementedError();

  @override
  // TODO: implement custom_card_bus_list_view_route_text
  String get custom_card_bus_list_view_route_text => throw UnimplementedError();

  @override
  // TODO: implement custom_card_campaign_available_points_text
  String get custom_card_campaign_available_points_text =>
      throw UnimplementedError();

  @override
  // TODO: implement custom_card_campaign_points_accumulated_text
  String get custom_card_campaign_points_accumulated_text =>
      throw UnimplementedError();

  @override
  // TODO: implement custom_card_campaign_points_campaign_ended_text
  String get custom_card_campaign_points_campaign_ended_text =>
      throw UnimplementedError();

  @override
  String custom_card_campaign_points_dates_text(
      Object dateEnd, Object dateStart) {
    // TODO: implement custom_card_campaign_points_dates_text
    throw UnimplementedError();
  }

  @override
  // TODO: implement custom_card_campaign_points_redeem_text
  String get custom_card_campaign_points_redeem_text =>
      throw UnimplementedError();

  @override
  // TODO: implement custom_card_campaign_points_redeemed_text
  String get custom_card_campaign_points_redeemed_text =>
      throw UnimplementedError();

  @override
  // TODO: implement custom_dialog_start_route_error_validation_text
  String get custom_dialog_start_route_error_validation_text =>
      throw UnimplementedError();

  @override
  // TODO: implement custom_list_tile_redeem_points_appbar_text
  String get custom_list_tile_redeem_points_appbar_text =>
      throw UnimplementedError();

  @override
  // TODO: implement custom_list_tile_redeem_points_dialog_text
  String get custom_list_tile_redeem_points_dialog_text =>
      throw UnimplementedError();

  @override
  // TODO: implement custom_list_tile_redeem_points_title_text
  String get custom_list_tile_redeem_points_title_text =>
      throw UnimplementedError();

  @override
  // TODO: implement custom_reservation_dialog_arrive_text
  String get custom_reservation_dialog_arrive_text =>
      throw UnimplementedError();

  @override
  // TODO: implement custom_reservation_dialog_subtitle_text
  String get custom_reservation_dialog_subtitle_text =>
      throw UnimplementedError();

  @override
  // TODO: implement custom_reservation_dialog_title_text
  String get custom_reservation_dialog_title_text => throw UnimplementedError();

  @override
  // TODO: implement data_rights
  String get data_rights => throw UnimplementedError();

  @override
  // TODO: implement data_rights_content1
  String get data_rights_content1 => throw UnimplementedError();

  @override
  // TODO: implement data_rights_content2
  String get data_rights_content2 => throw UnimplementedError();

  @override
  // TODO: implement data_rights_content3
  String get data_rights_content3 => throw UnimplementedError();

  @override
  // TODO: implement data_rights_content4
  String get data_rights_content4 => throw UnimplementedError();

  @override
  // TODO: implement data_rights_content5
  String get data_rights_content5 => throw UnimplementedError();

  @override
  // TODO: implement data_rights_content6
  String get data_rights_content6 => throw UnimplementedError();

  @override
  // TODO: implement dateBirth
  String get dateBirth => throw UnimplementedError();

  @override
  // TODO: implement dateFormat
  String get dateFormat => throw UnimplementedError();

  @override
  // TODO: implement dearuser
  String get dearuser => throw UnimplementedError();

  @override
  // TODO: implement delete
  String get delete => throw UnimplementedError();

  @override
  // TODO: implement deleteaccount
  String get deleteaccount => throw UnimplementedError();

  @override
  // TODO: implement departuretime
  String get departuretime => throw UnimplementedError();

  @override
  // TODO: implement dependenciaAlert
  String get dependenciaAlert => throw UnimplementedError();

  @override
  // TODO: implement destination
  String get destination => throw UnimplementedError();

  @override
  // TODO: implement destinationadded
  String get destinationadded => throw UnimplementedError();

  @override
  // TODO: implement detailsforyourremotework
  String get detailsforyourremotework => throw UnimplementedError();

  @override
  // TODO: implement detailsforyourreservation
  String get detailsforyourreservation => throw UnimplementedError();

  @override
  // TODO: implement developby
  String get developby => throw UnimplementedError();

  @override
  // TODO: implement dialogs_favorite_trip_dialog_hint
  String get dialogs_favorite_trip_dialog_hint => throw UnimplementedError();

  @override
  // TODO: implement dialogs_favorite_trip_dialog_text
  String get dialogs_favorite_trip_dialog_text => throw UnimplementedError();

  @override
  // TODO: implement direccionAlert
  String get direccionAlert => throw UnimplementedError();

  @override
  // TODO: implement distance
  String get distance => throw UnimplementedError();

  @override
  // TODO: implement duration
  String get duration => throw UnimplementedError();

  @override
  // TODO: implement electronicmail
  String get electronicmail => throw UnimplementedError();

  @override
  // TODO: implement emissionsGenerated
  String get emissionsGenerated => throw UnimplementedError();

  @override
  // TODO: implement emptyPickerColor
  String get emptyPickerColor => throw UnimplementedError();

  @override
  // TODO: implement emptyTextFieldModel
  String get emptyTextFieldModel => throw UnimplementedError();

  @override
  // TODO: implement emptyTextFieldPlate
  String get emptyTextFieldPlate => throw UnimplementedError();

  @override
  // TODO: implement emptyTextFieldSlots
  String get emptyTextFieldSlots => throw UnimplementedError();

  @override
  // TODO: implement endInLocation
  String get endInLocation => throw UnimplementedError();

  @override
  // TODO: implement endTrip
  String get endTrip => throw UnimplementedError();

  @override
  // TODO: implement endTripCongrats
  String get endTripCongrats => throw UnimplementedError();

  @override
  // TODO: implement enddate
  String get enddate => throw UnimplementedError();

  @override
  // TODO: implement errorAlertRegisterVehicle
  String get errorAlertRegisterVehicle => throw UnimplementedError();

  @override
  // TODO: implement errorEndingTrip
  String get errorEndingTrip => throw UnimplementedError();

  @override
  // TODO: implement errorInPlate
  String get errorInPlate => throw UnimplementedError();

  @override
  // TODO: implement errorInReserve
  String get errorInReserve => throw UnimplementedError();

  @override
  // TODO: implement errorInSeats
  String get errorInSeats => throw UnimplementedError();

  @override
  // TODO: implement errorInSelectAnHour
  String get errorInSelectAnHour => throw UnimplementedError();

  @override
  // TODO: implement errorMessage
  String get errorMessage => throw UnimplementedError();

  @override
  // TODO: implement errorMessageCredentials
  String get errorMessageCredentials => throw UnimplementedError();

  @override
  // TODO: implement errorUserAlreadyRegister
  String get errorUserAlreadyRegister => throw UnimplementedError();

  @override
  // TODO: implement exception_favorite_headquarter_services
  String get exception_favorite_headquarter_services =>
      throw UnimplementedError();

  @override
  // TODO: implement exclusion_of_liability1
  String get exclusion_of_liability1 => throw UnimplementedError();

  @override
  // TODO: implement exclusion_of_liability2
  String get exclusion_of_liability2 => throw UnimplementedError();

  @override
  // TODO: implement exclusion_of_liability3
  String get exclusion_of_liability3 => throw UnimplementedError();

  @override
  // TODO: implement exclusion_of_liability_header
  String get exclusion_of_liability_header => throw UnimplementedError();

  @override
  // TODO: implement exercise
  String get exercise => throw UnimplementedError();

  @override
  // TODO: implement exercise_rights
  String get exercise_rights => throw UnimplementedError();

  @override
  // TODO: implement exercise_rights_detail
  String get exercise_rights_detail => throw UnimplementedError();

  @override
  // TODO: implement exercise_rights_detail2
  String get exercise_rights_detail2 => throw UnimplementedError();

  @override
  // TODO: implement expiredtoken
  String get expiredtoken => throw UnimplementedError();

  @override
  // TODO: implement favoriteplacesnotfound
  String get favoriteplacesnotfound => throw UnimplementedError();

  @override
  // TODO: implement female
  String get female => throw UnimplementedError();

  @override
  // TODO: implement fieldswith
  String get fieldswith => throw UnimplementedError();

  @override
  // TODO: implement finance
  String get finance => throw UnimplementedError();

  @override
  // TODO: implement finish
  String get finish => throw UnimplementedError();

  @override
  // TODO: implement finished
  String get finished => throw UnimplementedError();

  @override
  // TODO: implement finishedyourremotework
  String get finishedyourremotework => throw UnimplementedError();

  @override
  // TODO: implement fotfound
  String get fotfound => throw UnimplementedError();

  @override
  // TODO: implement frequentlyaskedquestions
  String get frequentlyaskedquestions => throw UnimplementedError();

  @override
  // TODO: implement fuel
  String get fuel => throw UnimplementedError();

  @override
  // TODO: implement givenNames
  String get givenNames => throw UnimplementedError();

  @override
  // TODO: implement global_business_route_text
  String get global_business_route_text => throw UnimplementedError();

  @override
  // TODO: implement global_carpooling_text
  String get global_carpooling_text => throw UnimplementedError();

  @override
  // TODO: implement global_points_text
  String get global_points_text => throw UnimplementedError();

  @override
  // TODO: implement global_telecommuting_text
  String get global_telecommuting_text => throw UnimplementedError();

  @override
  // TODO: implement global_timeout_exception
  String get global_timeout_exception => throw UnimplementedError();

  @override
  // TODO: implement gpsDisabled
  String get gpsDisabled => throw UnimplementedError();

  @override
  // TODO: implement hours
  String get hours => throw UnimplementedError();

  @override
  // TODO: implement hoursofrest
  String get hoursofrest => throw UnimplementedError();

  @override
  // TODO: implement ifyoudelete
  String get ifyoudelete => throw UnimplementedError();

  @override
  // TODO: implement indicatorsforremotework
  String get indicatorsforremotework => throw UnimplementedError();

  @override
  // TODO: implement indicatorsofmyjourney
  String get indicatorsofmyjourney => throw UnimplementedError();

  @override
  // TODO: implement international_service_clause
  String get international_service_clause => throw UnimplementedError();

  @override
  // TODO: implement invalidEmail
  String get invalidEmail => throw UnimplementedError();

  @override
  // TODO: implement jurisdiction_clause
  String get jurisdiction_clause => throw UnimplementedError();

  @override
  // TODO: implement knowledge_update
  String get knowledge_update => throw UnimplementedError();

  @override
  // TODO: implement knowledge_update_content1
  String get knowledge_update_content1 => throw UnimplementedError();

  @override
  // TODO: implement knowledge_update_content2
  String get knowledge_update_content2 => throw UnimplementedError();

  @override
  // TODO: implement languageoftheapp
  String get languageoftheapp => throw UnimplementedError();

  @override
  // TODO: implement lastName
  String get lastName => throw UnimplementedError();

  @override
  // TODO: implement licenseplate
  String get licenseplate => throw UnimplementedError();

  @override
  // TODO: implement loadingData
  String get loadingData => throw UnimplementedError();

  @override
  // TODO: implement localeName
  String get localeName => throw UnimplementedError();

  @override
  // TODO: implement locationDenied
  String get locationDenied => throw UnimplementedError();

  @override
  // TODO: implement loginWithADFS
  String get loginWithADFS => throw UnimplementedError();

  @override
  // TODO: implement loginWithMicrosoft
  String get loginWithMicrosoft => throw UnimplementedError();

  @override
  // TODO: implement logout
  String get logout => throw UnimplementedError();

  @override
  // TODO: implement maintenance
  String get maintenance => throw UnimplementedError();

  @override
  // TODO: implement maintenance_information
  String get maintenance_information => throw UnimplementedError();

  @override
  // TODO: implement maintenancewindow
  String get maintenancewindow => throw UnimplementedError();

  @override
  // TODO: implement male
  String get male => throw UnimplementedError();

  @override
  // TODO: implement meetingpoint
  String get meetingpoint => throw UnimplementedError();

  @override
  // TODO: implement messageErrorEndingTrip
  String get messageErrorEndingTrip => throw UnimplementedError();

  @override
  // TODO: implement minutes
  String get minutes => throw UnimplementedError();

  @override
  // TODO: implement myfavoritedestinations
  String get myfavoritedestinations => throw UnimplementedError();

  @override
  // TODO: implement mypoints
  String get mypoints => throw UnimplementedError();

  @override
  // TODO: implement myrequests
  String get myrequests => throw UnimplementedError();

  @override
  // TODO: implement myreservations
  String get myreservations => throw UnimplementedError();

  @override
  // TODO: implement mytelecommuniting
  String get mytelecommuniting => throw UnimplementedError();

  @override
  // TODO: implement myvehicles
  String get myvehicles => throw UnimplementedError();

  @override
  // TODO: implement newTrip
  String get newTrip => throw UnimplementedError();

  @override
  // TODO: implement nextpassenger
  String get nextpassenger => throw UnimplementedError();

  @override
  // TODO: implement noTravelHistory
  String get noTravelHistory => throw UnimplementedError();

  @override
  // TODO: implement nonbinary
  String get nonbinary => throw UnimplementedError();

  @override
  // TODO: implement notice
  String get notice => throw UnimplementedError();

  @override
  // TODO: implement notification
  String get notification => throw UnimplementedError();

  @override
  // TODO: implement notification_content
  String get notification_content => throw UnimplementedError();

  @override
  // TODO: implement notifications
  String get notifications => throw UnimplementedError();

  @override
  // TODO: implement notyetstarted
  String get notyetstarted => throw UnimplementedError();

  @override
  // TODO: implement ok
  String get ok => throw UnimplementedError();

  @override
  // TODO: implement openSettings
  String get openSettings => throw UnimplementedError();

  @override
  // TODO: implement others
  String get others => throw UnimplementedError();

  @override
  // TODO: implement pendingTrips
  String get pendingTrips => throw UnimplementedError();

  @override
  // TODO: implement pending_trips_view_address_text
  String get pending_trips_view_address_text => throw UnimplementedError();

  @override
  // TODO: implement pending_trips_view_date_text
  String get pending_trips_view_date_text => throw UnimplementedError();

  @override
  // TODO: implement pending_trips_view_error_start_trip_text
  String get pending_trips_view_error_start_trip_text =>
      throw UnimplementedError();

  @override
  String pending_trips_view_subtitle_text(
      String originAddress, String destinationAddress) {
    // TODO: implement pending_trips_view_subtitle_text
    throw UnimplementedError();
  }

  @override
  // TODO: implement pending_trips_view_title_text
  String get pending_trips_view_title_text => throw UnimplementedError();

  @override
  // TODO: implement pleaseBirthDate
  String get pleaseBirthDate => throw UnimplementedError();

  @override
  // TODO: implement pleaseCellphone
  String get pleaseCellphone => throw UnimplementedError();

  @override
  // TODO: implement pleaseGender
  String get pleaseGender => throw UnimplementedError();

  @override
  // TODO: implement pleaseGivenNames
  String get pleaseGivenNames => throw UnimplementedError();

  @override
  // TODO: implement pleaseLastName
  String get pleaseLastName => throw UnimplementedError();

  @override
  // TODO: implement pleasePrefix
  String get pleasePrefix => throw UnimplementedError();

  @override
  // TODO: implement pleaseResentCode
  String get pleaseResentCode => throw UnimplementedError();

  @override
  // TODO: implement pleaseWait
  String get pleaseWait => throw UnimplementedError();

  @override
  String get points => 'Points';

  @override
  // TODO: implement points_view_campaign_title_text
  String get points_view_campaign_title_text => throw UnimplementedError();

  @override
  // TODO: implement points_view_error_load_campaigns_text
  String get points_view_error_load_campaigns_text =>
      throw UnimplementedError();

  @override
  // TODO: implement points_view_soon_campaign_title_text
  String get points_view_soon_campaign_title_text => throw UnimplementedError();

  @override
  // TODO: implement popUpMessage
  String get popUpMessage => throw UnimplementedError();

  @override
  // TODO: implement privacy_policy_update
  String get privacy_policy_update => throw UnimplementedError();

  @override
  // TODO: implement privacypolicy
  String get privacypolicy => throw UnimplementedError();

  @override
  // TODO: implement processingofdata
  String get processingofdata => throw UnimplementedError();

  @override
  // TODO: implement profile
  String get profile => throw UnimplementedError();

  @override
  // TODO: implement publishButton
  String get publishButton => throw UnimplementedError();

  @override
  // TODO: implement purpose
  String get purpose => throw UnimplementedError();

  @override
  // TODO: implement purpose_content1
  String get purpose_content1 => throw UnimplementedError();

  @override
  // TODO: implement purpose_content2
  String get purpose_content2 => throw UnimplementedError();

  @override
  // TODO: implement purpose_content3
  String get purpose_content3 => throw UnimplementedError();

  @override
  // TODO: implement purpose_content4
  String get purpose_content4 => throw UnimplementedError();

  @override
  // TODO: implement purpose_content5
  String get purpose_content5 => throw UnimplementedError();

  @override
  // TODO: implement purpose_content6
  String get purpose_content6 => throw UnimplementedError();

  @override
  // TODO: implement purpose_content7
  String get purpose_content7 => throw UnimplementedError();

  @override
  // TODO: implement purpose_content8
  String get purpose_content8 => throw UnimplementedError();

  @override
  // TODO: implement purpose_content9
  String get purpose_content9 => throw UnimplementedError();

  @override
  // TODO: implement reSend
  String get reSend => throw UnimplementedError();

  @override
  // TODO: implement recentdestinations
  String get recentdestinations => throw UnimplementedError();

  @override
  // TODO: implement recentlocations
  String get recentlocations => throw UnimplementedError();

  @override
  // TODO: implement recommendDistance
  String get recommendDistance => throw UnimplementedError();

  @override
  // TODO: implement registerVehicle
  String get registerVehicle => throw UnimplementedError();

  @override
  // TODO: implement register_form_first_information_gender_picker
  String get register_form_first_information_gender_picker =>
      throw UnimplementedError();

  @override
  // TODO: implement register_form_first_information_gender_text
  String get register_form_first_information_gender_text =>
      throw UnimplementedError();

  @override
  // TODO: implement register_form_transport_error_vehicles_selected
  String get register_form_transport_error_vehicles_selected =>
      throw UnimplementedError();

  @override
  String register_form_work_information_days_picker(String days) {
    // TODO: implement register_form_work_information_days_picker
    throw UnimplementedError();
  }

  @override
  // TODO: implement register_form_work_information_dependency_picker
  String get register_form_work_information_dependency_picker =>
      throw UnimplementedError();

  @override
  // TODO: implement register_form_work_information_dependency_text
  String get register_form_work_information_dependency_text =>
      throw UnimplementedError();

  @override
  // TODO: implement register_form_work_information_error_days_worked
  String get register_form_work_information_error_days_worked =>
      throw UnimplementedError();

  @override
  // TODO: implement register_form_work_information_headquarter_picker
  String get register_form_work_information_headquarter_picker =>
      throw UnimplementedError();

  @override
  // TODO: implement register_form_work_information_headquarter_text
  String get register_form_work_information_headquarter_text =>
      throw UnimplementedError();

  @override
  // TODO: implement register_form_work_information_personal_data
  String get register_form_work_information_personal_data =>
      throw UnimplementedError();

  @override
  // TODO: implement register_form_work_information_personal_data_text
  String get register_form_work_information_personal_data_text =>
      throw UnimplementedError();

  @override
  // TODO: implement register_form_work_information_term_conditions
  String get register_form_work_information_term_conditions =>
      throw UnimplementedError();

  @override
  // TODO: implement register_form_work_information_term_conditions_text
  String get register_form_work_information_term_conditions_text =>
      throw UnimplementedError();

  @override
  // TODO: implement register_form_work_information_work_days_text
  String get register_form_work_information_work_days_text =>
      throw UnimplementedError();

  @override
  // TODO: implement register_form_work_information_work_zone_picker
  String get register_form_work_information_work_zone_picker =>
      throw UnimplementedError();

  @override
  // TODO: implement register_form_work_information_work_zone_text
  String get register_form_work_information_work_zone_text =>
      throw UnimplementedError();

  @override
  // TODO: implement register_verification_code_error_validation_text
  String get register_verification_code_error_validation_text =>
      throw UnimplementedError();

  @override
  // TODO: implement registervehicle
  String get registervehicle => throw UnimplementedError();

  @override
  // TODO: implement registrationSuccessful
  String get registrationSuccessful => throw UnimplementedError();

  @override
  // TODO: implement registrationSuccessfulDescription
  String get registrationSuccessfulDescription => throw UnimplementedError();

  @override
  // TODO: implement reject
  String get reject => throw UnimplementedError();

  @override
  // TODO: implement rejected
  String get rejected => throw UnimplementedError();

  @override
  // TODO: implement relationship
  String get relationship => throw UnimplementedError();

  @override
  // TODO: implement relationship_with_APPIMOTION
  String get relationship_with_APPIMOTION => throw UnimplementedError();

  @override
  // TODO: implement rememberselectdriver
  String get rememberselectdriver => throw UnimplementedError();

  @override
  // TODO: implement remote_work_report_full_time_text
  String get remote_work_report_full_time_text => throw UnimplementedError();

  @override
  // TODO: implement remote_work_title_text
  String get remote_work_title_text => throw UnimplementedError();

  @override
  // TODO: implement remote_work_watch_telecommuting_text
  String get remote_work_watch_telecommuting_text => throw UnimplementedError();

  @override
  // TODO: implement remote_work_working_remotely_today_text
  String get remote_work_working_remotely_today_text =>
      throw UnimplementedError();

  @override
  // TODO: implement remove
  String get remove => throw UnimplementedError();

  @override
  // TODO: implement requestCarpoolingBody
  String get requestCarpoolingBody => throw UnimplementedError();

  @override
  // TODO: implement requestCarpoolingTitle
  String get requestCarpoolingTitle => throw UnimplementedError();

  @override
  // TODO: implement requests
  String get requests => throw UnimplementedError();

  @override
  // TODO: implement reservations_business_route_details_title_text
  String get reservations_business_route_details_title_text =>
      throw UnimplementedError();

  @override
  // TODO: implement reserve
  String get reserve => throw UnimplementedError();

  @override
  // TODO: implement retry
  String get retry => throw UnimplementedError();

  @override
  // TODO: implement right_to_suspend_clause
  String get right_to_suspend_clause => throw UnimplementedError();

  @override
  // TODO: implement rights_and_protection1
  String get rights_and_protection1 => throw UnimplementedError();

  @override
  // TODO: implement rights_and_protection2
  String get rights_and_protection2 => throw UnimplementedError();

  @override
  // TODO: implement rights_and_protection3
  String get rights_and_protection3 => throw UnimplementedError();

  @override
  // TODO: implement rights_and_protection4
  String get rights_and_protection4 => throw UnimplementedError();

  @override
  // TODO: implement rights_and_protection5
  String get rights_and_protection5 => throw UnimplementedError();

  @override
  // TODO: implement rights_and_protection6
  String get rights_and_protection6 => throw UnimplementedError();

  @override
  // TODO: implement rights_and_protection7
  String get rights_and_protection7 => throw UnimplementedError();

  @override
  // TODO: implement route
  String get route => throw UnimplementedError();

  @override
  // TODO: implement safety_tips
  String get safety_tips => throw UnimplementedError();

  @override
  // TODO: implement safety_tips1
  String get safety_tips1 => throw UnimplementedError();

  @override
  // TODO: implement safety_tips2
  String get safety_tips2 => throw UnimplementedError();

  @override
  // TODO: implement safety_tips3
  String get safety_tips3 => throw UnimplementedError();

  @override
  // TODO: implement safety_tips4
  String get safety_tips4 => throw UnimplementedError();

  @override
  // TODO: implement safety_tips5
  String get safety_tips5 => throw UnimplementedError();

  @override
  // TODO: implement safety_tips6
  String get safety_tips6 => throw UnimplementedError();

  @override
  // TODO: implement safety_tips7
  String get safety_tips7 => throw UnimplementedError();

  @override
  // TODO: implement safety_tips8
  String get safety_tips8 => throw UnimplementedError();

  @override
  // TODO: implement safety_tips9
  String get safety_tips9 => throw UnimplementedError();

  @override
  // TODO: implement save
  String get save => throw UnimplementedError();

  @override
  // TODO: implement search
  String get search => throw UnimplementedError();

  @override
  // TODO: implement searchandadddestination
  String get searchandadddestination => throw UnimplementedError();

  @override
  // TODO: implement searchlocation
  String get searchlocation => throw UnimplementedError();

  @override
  // TODO: implement searchresults
  String get searchresults => throw UnimplementedError();

  @override
  // TODO: implement sedeAlert
  String get sedeAlert => throw UnimplementedError();

  @override
  // TODO: implement selectAnHour
  String get selectAnHour => throw UnimplementedError();

  @override
  // TODO: implement sendmessage
  String get sendmessage => throw UnimplementedError();

  @override
  // TODO: implement servererror
  String get servererror => throw UnimplementedError();

  @override
  // TODO: implement services1
  String get services1 => throw UnimplementedError();

  @override
  // TODO: implement services2
  String get services2 => throw UnimplementedError();

  @override
  // TODO: implement services3
  String get services3 => throw UnimplementedError();

  @override
  // TODO: implement services4
  String get services4 => throw UnimplementedError();

  @override
  // TODO: implement services5
  String get services5 => throw UnimplementedError();

  @override
  // TODO: implement services6
  String get services6 => throw UnimplementedError();

  @override
  // TODO: implement services7
  String get services7 => throw UnimplementedError();

  @override
  // TODO: implement services_header
  String get services_header => throw UnimplementedError();

  @override
  // TODO: implement servicionodisponible
  String get servicionodisponible => throw UnimplementedError();

  @override
  // TODO: implement settings
  String get settings => throw UnimplementedError();

  @override
  // TODO: implement shared_vehicle1
  String get shared_vehicle1 => throw UnimplementedError();

  @override
  // TODO: implement shared_vehicle2
  String get shared_vehicle2 => throw UnimplementedError();

  @override
  // TODO: implement shared_vehicle3
  String get shared_vehicle3 => throw UnimplementedError();

  @override
  // TODO: implement shared_vehicle4
  String get shared_vehicle4 => throw UnimplementedError();

  @override
  // TODO: implement shared_vehicle5
  String get shared_vehicle5 => throw UnimplementedError();

  @override
  // TODO: implement shared_vehicle_header
  String get shared_vehicle_header => throw UnimplementedError();

  @override
  // TODO: implement singUp
  String get singUp => throw UnimplementedError();

  @override
  // TODO: implement slots
  String get slots => throw UnimplementedError();

  @override
  // TODO: implement somethingWentWrong
  String get somethingWentWrong => throw UnimplementedError();

  @override
  // TODO: implement start
  String get start => throw UnimplementedError();

  @override
  // TODO: implement startInYourLocation
  String get startInYourLocation => throw UnimplementedError();

  @override
  // TODO: implement startatyourlocation
  String get startatyourlocation => throw UnimplementedError();

  @override
  // TODO: implement startdate
  String get startdate => throw UnimplementedError();

  @override
  // TODO: implement startingPoint
  String get startingPoint => throw UnimplementedError();

  @override
  // TODO: implement successfuledition
  String get successfuledition => throw UnimplementedError();

  @override
  // TODO: implement supplies
  String get supplies => throw UnimplementedError();

  @override
  // TODO: implement support_home_view_any_problem_text
  String get support_home_view_any_problem_text => throw UnimplementedError();

  @override
  // TODO: implement system_connection1
  String get system_connection1 => throw UnimplementedError();

  @override
  // TODO: implement system_connection2
  String get system_connection2 => throw UnimplementedError();

  @override
  // TODO: implement system_connection3
  String get system_connection3 => throw UnimplementedError();

  @override
  // TODO: implement system_connection_header
  String get system_connection_header => throw UnimplementedError();

  @override
  // TODO: implement technicalsupport
  String get technicalsupport => throw UnimplementedError();

  @override
  // TODO: implement termConditionsMessage
  String get termConditionsMessage => throw UnimplementedError();

  @override
  // TODO: implement termConditionsMessageTitle
  String get termConditionsMessageTitle => throw UnimplementedError();

  @override
  // TODO: implement terminosCondicionesAlert
  String get terminosCondicionesAlert => throw UnimplementedError();

  @override
  // TODO: implement termsandconditions
  String get termsandconditions => throw UnimplementedError();

  @override
  // TODO: implement termsandconditions1
  String get termsandconditions1 => throw UnimplementedError();

  @override
  // TODO: implement termsandconditions2
  String get termsandconditions2 => throw UnimplementedError();

  @override
  // TODO: implement termsandconditions3
  String get termsandconditions3 => throw UnimplementedError();

  @override
  // TODO: implement termsandconditions4
  String get termsandconditions4 => throw UnimplementedError();

  @override
  // TODO: implement termsandconditions5
  String get termsandconditions5 => throw UnimplementedError();

  @override
  // TODO: implement termsandconditions6
  String get termsandconditions6 => throw UnimplementedError();

  @override
  // TODO: implement termsandconditions7
  String get termsandconditions7 => throw UnimplementedError();

  @override
  // TODO: implement termsandconditions8
  String get termsandconditions8 => throw UnimplementedError();

  @override
  // TODO: implement termsandconditions9
  String get termsandconditions9 => throw UnimplementedError();

  @override
  // TODO: implement termsofuse
  String get termsofuse => throw UnimplementedError();

  @override
  // TODO: implement test
  String get test => throw UnimplementedError();

  @override
  // TODO: implement text1
  String get text1 => throw UnimplementedError();

  @override
  // TODO: implement text2
  String get text2 => throw UnimplementedError();

  @override
  // TODO: implement text3
  String get text3 => throw UnimplementedError();

  @override
  // TODO: implement text4
  String get text4 => throw UnimplementedError();

  @override
  // TODO: implement text5
  String get text5 => throw UnimplementedError();

  @override
  // TODO: implement text6
  String get text6 => throw UnimplementedError();

  @override
  // TODO: implement text7
  String get text7 => throw UnimplementedError();

  @override
  // TODO: implement text8
  String get text8 => throw UnimplementedError();

  @override
  // TODO: implement textchat
  String get textchat => throw UnimplementedError();

  @override
  // TODO: implement there_are_no_routes
  String get there_are_no_routes => throw UnimplementedError();

  @override
  // TODO: implement therearenoreservationsavailable
  String get therearenoreservationsavailable => throw UnimplementedError();

  @override
  // TODO: implement thereisalreadyanactivetelecommuting
  String get thereisalreadyanactivetelecommuting => throw UnimplementedError();

  @override
  // TODO: implement theuserwassuccessfullyedited
  String get theuserwassuccessfullyedited => throw UnimplementedError();

  @override
  // TODO: implement thisaction
  String get thisaction => throw UnimplementedError();

  @override
  // TODO: implement time
  String get time => throw UnimplementedError();

  @override
  // TODO: implement today
  String get today => throw UnimplementedError();

  @override
  // TODO: implement toinvitepassengers
  String get toinvitepassengers => throw UnimplementedError();

  @override
  // TODO: implement totalhourscannot
  String get totalhourscannot => throw UnimplementedError();

  @override
  // TODO: implement tratamien
  String get tratamien => throw UnimplementedError();

  @override
  // TODO: implement tratamien1
  String get tratamien1 => throw UnimplementedError();

  @override
  // TODO: implement tratamien2
  String get tratamien2 => throw UnimplementedError();

  @override
  // TODO: implement tratamien3
  String get tratamien3 => throw UnimplementedError();

  @override
  // TODO: implement tratamientosDatosPersonalesAlert
  String get tratamientosDatosPersonalesAlert => throw UnimplementedError();

  @override
  // TODO: implement travelhistory
  String get travelhistory => throw UnimplementedError();

  @override
  // TODO: implement tripDetails
  String get tripDetails => throw UnimplementedError();

  @override
  // TODO: implement trip_carpooling_driver_body_available_slots_text
  String get trip_carpooling_driver_body_available_slots_text =>
      throw UnimplementedError();

  @override
  // TODO: implement trip_carpooling_driver_body_departure_date_text
  String get trip_carpooling_driver_body_departure_date_text =>
      throw UnimplementedError();

  @override
  // TODO: implement trip_carpooling_driver_body_departure_time_text
  String get trip_carpooling_driver_body_departure_time_text =>
      throw UnimplementedError();

  @override
  // TODO: implement trip_carpooling_driver_body_destination_text
  String get trip_carpooling_driver_body_destination_text =>
      throw UnimplementedError();

  @override
  // TODO: implement trip_carpooling_driver_body_name_text
  String get trip_carpooling_driver_body_name_text =>
      throw UnimplementedError();

  @override
  // TODO: implement trip_carpooling_driver_body_origin_text
  String get trip_carpooling_driver_body_origin_text =>
      throw UnimplementedError();

  @override
  // TODO: implement trip_carpooling_driver_list_filter_button_apply_text
  String get trip_carpooling_driver_list_filter_button_apply_text =>
      throw UnimplementedError();

  @override
  // TODO: implement trip_carpooling_driver_list_filter_clear_text
  String get trip_carpooling_driver_list_filter_clear_text =>
      throw UnimplementedError();

  @override
  // TODO: implement trip_carpooling_driver_list_filter_date_text
  String get trip_carpooling_driver_list_filter_date_text =>
      throw UnimplementedError();

  @override
  // TODO: implement trip_carpooling_driver_list_filter_name_text
  String get trip_carpooling_driver_list_filter_name_text =>
      throw UnimplementedError();

  @override
  // TODO: implement trip_carpooling_driver_list_filter_title_text
  String get trip_carpooling_driver_list_filter_title_text =>
      throw UnimplementedError();

  @override
  String trip_carpooling_driver_list_subtitle_text(Object selectedDate) {
    // TODO: implement trip_carpooling_driver_list_subtitle_text
    throw UnimplementedError();
  }

  @override
  // TODO: implement trip_carpooling_driver_list_title_text
  String get trip_carpooling_driver_list_title_text =>
      throw UnimplementedError();

  @override
  // TODO: implement trip_transport_menu_no_route_title_text
  String get trip_transport_menu_no_route_title_text =>
      throw UnimplementedError();

  @override
  // TODO: implement trip_transport_menu_show_map_text
  String get trip_transport_menu_show_map_text => throw UnimplementedError();

  @override
  // TODO: implement trip_transport_menu_show_trip_information_text
  String get trip_transport_menu_show_trip_information_text =>
      throw UnimplementedError();

  @override
  // TODO: implement tripcancelledsuccessfully
  String get tripcancelledsuccessfully => throw UnimplementedError();

  @override
  // TODO: implement tripdeleted
  String get tripdeleted => throw UnimplementedError();

  @override
  // TODO: implement understandwhat
  String get understandwhat => throw UnimplementedError();

  @override
  // TODO: implement unknownError
  String get unknownError => throw UnimplementedError();

  @override
  // TODO: implement update_vehicle_title_text
  String get update_vehicle_title_text => throw UnimplementedError();

  @override
  // TODO: implement updatedvehicle
  String get updatedvehicle => throw UnimplementedError();

  @override
  // TODO: implement user_account1
  String get user_account1 => throw UnimplementedError();

  @override
  // TODO: implement user_account2
  String get user_account2 => throw UnimplementedError();

  @override
  // TODO: implement user_account3
  String get user_account3 => throw UnimplementedError();

  @override
  // TODO: implement user_account4
  String get user_account4 => throw UnimplementedError();

  @override
  // TODO: implement user_account5
  String get user_account5 => throw UnimplementedError();

  @override
  // TODO: implement user_account6
  String get user_account6 => throw UnimplementedError();

  @override
  // TODO: implement user_configuration_controller_code_send_text
  String get user_configuration_controller_code_send_text =>
      throw UnimplementedError();

  @override
  // TODO: implement user_controller_delete_account_description
  String get user_controller_delete_account_description =>
      throw UnimplementedError();

  @override
  // TODO: implement user_controller_delete_account_title
  String get user_controller_delete_account_title => throw UnimplementedError();

  @override
  // TODO: implement user_declaration
  String get user_declaration => throw UnimplementedError();

  @override
  // TODO: implement user_declaration_detail
  String get user_declaration_detail => throw UnimplementedError();

  @override
  // TODO: implement user_declaration_note
  String get user_declaration_note => throw UnimplementedError();

  @override
  // TODO: implement user_rights
  String get user_rights => throw UnimplementedError();

  @override
  // TODO: implement user_support
  String get user_support => throw UnimplementedError();

  @override
  // TODO: implement useravailable
  String get useravailable => throw UnimplementedError();

  @override
  // TODO: implement usualTransport
  String get usualTransport => throw UnimplementedError();

  @override
  // TODO: implement vehiclecolor
  String get vehiclecolor => throw UnimplementedError();

  @override
  // TODO: implement vehiclemodel
  String get vehiclemodel => throw UnimplementedError();

  @override
  // TODO: implement vehiclemodification
  String get vehiclemodification => throw UnimplementedError();

  @override
  // TODO: implement vehicletype
  String get vehicletype => throw UnimplementedError();

  @override
  // TODO: implement veracity
  String get veracity => throw UnimplementedError();

  @override
  // TODO: implement veracity_information
  String get veracity_information => throw UnimplementedError();

  @override
  // TODO: implement veracity_information2
  String get veracity_information2 => throw UnimplementedError();

  @override
  // TODO: implement verification
  String get verification => throw UnimplementedError();

  @override
  // TODO: implement verificationMessage
  String get verificationMessage => throw UnimplementedError();

  @override
  // TODO: implement verificationQuestion
  String get verificationQuestion => throw UnimplementedError();

  @override
  // TODO: implement version
  String get version => throw UnimplementedError();

  @override
  // TODO: implement whenstartingyourtrip
  String get whenstartingyourtrip => throw UnimplementedError();

  @override
  // TODO: implement whereDoUWantGo
  String get whereDoUWantGo => throw UnimplementedError();

  @override
  // TODO: implement withDriver
  String get withDriver => throw UnimplementedError();

  @override
  // TODO: implement withdrawal_process
  String get withdrawal_process => throw UnimplementedError();

  @override
  // TODO: implement wouldyoulike
  String get wouldyoulike => throw UnimplementedError();

  @override
  // TODO: implement yearsold
  String get yearsold => throw UnimplementedError();

  @override
  // TODO: implement yes
  String get yes => throw UnimplementedError();

  @override
  // TODO: implement youarealready
  String get youarealready => throw UnimplementedError();

  @override
  // TODO: implement youareinvehicle
  String get youareinvehicle => throw UnimplementedError();

  @override
  // TODO: implement youcannotcompletetelecommuting
  String get youcannotcompletetelecommuting => throw UnimplementedError();

  @override
  // TODO: implement youcannotendyouride
  String get youcannotendyouride => throw UnimplementedError();

  @override
  // TODO: implement youreportedremotework
  String get youreportedremotework => throw UnimplementedError();

  @override
  // TODO: implement zoneAlert
  String get zoneAlert => throw UnimplementedError();

  @override
  // TODO: implement zones_controller_dialog_error_description_text
  String get zones_controller_dialog_error_description_text =>
      throw UnimplementedError();

  @override
  // TODO: implement zones_controller_dialog_error_title_text
  String get zones_controller_dialog_error_title_text =>
      throw UnimplementedError();
}
