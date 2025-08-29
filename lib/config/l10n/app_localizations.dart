import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es')
  ];

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get account_and_privacy_english_language;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Spanish'**
  String get account_and_privacy_spanish_language;

  /// Remote work
  ///
  /// In en, this message translates to:
  /// **'Remote work'**
  String get global_telecommuting_text;

  /// Remote work
  ///
  /// In en, this message translates to:
  /// **'Carpooling'**
  String get global_carpooling_text;

  /// Remote work
  ///
  /// In en, this message translates to:
  /// **'Business Route'**
  String get global_business_route_text;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'There are no routes available'**
  String get there_are_no_routes;

  /// Remote work
  ///
  /// In en, this message translates to:
  /// **'Points'**
  String get global_points_text;

  /// The request took too long to complete
  ///
  /// In en, this message translates to:
  /// **'The request took too long to complete.'**
  String get global_timeout_exception;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Log In'**
  String get test;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get loginWithMicrosoft;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Login ADFS'**
  String get loginWithADFS;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an Appimotion account?'**
  String get appimotionAccount;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'We are performing maintenance, sorry for the inconvenience. Please try again later.'**
  String get maintenancewindow;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'For this distance we recommend:'**
  String get recommendDistance;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get singUp;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Business Email'**
  String get bussinesEmail;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Invalid email'**
  String get invalidEmail;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'My upcoming trips'**
  String get pendingTrips;

  /// My pending trips
  ///
  /// In en, this message translates to:
  /// **'My pending trips'**
  String get pending_trips_view_title_text;

  /// My pending trips
  ///
  /// In en, this message translates to:
  /// **'From: {originAddress} \nTo: {destinationAddress}'**
  String pending_trips_view_subtitle_text(
      String originAddress, String destinationAddress);

  /// My pending trips
  ///
  /// In en, this message translates to:
  /// **'Departure time:'**
  String get pending_trips_view_address_text;

  /// My pending trips
  ///
  /// In en, this message translates to:
  /// **'Departure date'**
  String get pending_trips_view_date_text;

  /// My pending trips
  ///
  /// In en, this message translates to:
  /// **'We are sorry, but the trip cannot start yet. The scheduled date and time have not yet arrived.'**
  String get pending_trips_view_error_start_trip_text;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Resend'**
  String get reSend;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Verification'**
  String get verification;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'You will receive a verification code to your business email address'**
  String get verificationMessage;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Verification Message'**
  String get verificationQuestion;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'The code you entered is incorrect, please try again.'**
  String get popUpMessage;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Given names'**
  String get givenNames;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Last Name'**
  String get lastName;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Date of birth'**
  String get dateBirth;

  /// No description provided for @cellphone.
  ///
  /// In en, this message translates to:
  /// **'Cell phone number'**
  String get cellphone;

  /// Successful Deletion
  ///
  /// In en, this message translates to:
  /// **'Successful Deletion'**
  String get user_controller_delete_account_title;

  /// We're sorry to see you go
  ///
  /// In en, this message translates to:
  /// **'We\'re sorry to see you go'**
  String get user_controller_delete_account_description;

  /// Code sent
  ///
  /// In en, this message translates to:
  /// **'Code sent'**
  String get user_configuration_controller_code_send_text;

  /// Please enter the complete code
  ///
  /// In en, this message translates to:
  /// **'Please enter the complete code'**
  String get register_verification_code_error_validation_text;

  /// Gender
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get register_form_first_information_gender_text;

  /// Select a gender
  ///
  /// In en, this message translates to:
  /// **'Select a gender'**
  String get register_form_first_information_gender_picker;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'All fields with (*) are required'**
  String get fieldswith;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Residential address'**
  String get address;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Main Office'**
  String get register_form_work_information_headquarter_text;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Work Zone'**
  String get register_form_work_information_work_zone_text;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Dependency'**
  String get register_form_work_information_dependency_text;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Work Days'**
  String get register_form_work_information_work_days_text;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Accept '**
  String get register_form_work_information_term_conditions_text;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'terms and conditions'**
  String get register_form_work_information_term_conditions;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'I accept the use of '**
  String get register_form_work_information_personal_data_text;

  /// I accept the use of personal data
  ///
  /// In en, this message translates to:
  /// **'personal data'**
  String get register_form_work_information_personal_data;

  /// usual place of business
  ///
  /// In en, this message translates to:
  /// **'Select usual place of business'**
  String get register_form_work_information_headquarter_picker;

  /// Select a zone
  ///
  /// In en, this message translates to:
  /// **'Select a zone'**
  String get register_form_work_information_work_zone_picker;

  /// Select the dependency
  ///
  /// In en, this message translates to:
  /// **'Select the dependency'**
  String get register_form_work_information_dependency_picker;

  /// No description provided for @register_form_work_information_days_picker.
  ///
  /// In en, this message translates to:
  /// **'{days, select, Mo{Monday} Tu{Tuesday} Wed{Wednesday} Thur{Thursday} Fri{Friday} Sat{Saturday} Sun{Sunday} other{they}}'**
  String register_form_work_information_days_picker(String days);

  ///
  ///
  /// In en, this message translates to:
  /// **'Please select days worked'**
  String get register_form_work_information_error_days_worked;

  ///
  ///
  /// In en, this message translates to:
  /// **'Please select a transport'**
  String get register_form_transport_error_vehicles_selected;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Usual means of transport'**
  String get usualTransport;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'An error has occurred, please try again'**
  String get errorMessage;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Sign up for Appimotion+ or correct your credentials'**
  String get errorMessageCredentials;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Registered user, please log in'**
  String get errorUserAlreadyRegister;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Unknown Error'**
  String get unknownError;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Please enter your name'**
  String get pleaseGivenNames;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Please enter your last name'**
  String get pleaseLastName;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Please enter your birth date'**
  String get pleaseBirthDate;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Please enter your cellphone number'**
  String get pleaseCellphone;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Please select a gender'**
  String get pleaseGender;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Please select a country prefix'**
  String get pleasePrefix;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Please enter your residential address'**
  String get direccionAlert;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Please select a zone'**
  String get zoneAlert;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Please select a department'**
  String get dependenciaAlert;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Please select a headquarters'**
  String get sedeAlert;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'You must accept the terms and conditions to proceed'**
  String get terminosCondicionesAlert;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'You must accept the treatment of personal data to proceed'**
  String get tratamientosDatosPersonalesAlert;

  /// Registration Successful
  ///
  /// In en, this message translates to:
  /// **'Registration Successful'**
  String get registrationSuccessful;

  /// Enter your username and password
  ///
  /// In en, this message translates to:
  /// **'Enter your username and password'**
  String get registrationSuccessfulDescription;

  /// Service location denied
  ///
  /// In en, this message translates to:
  /// **'Appimoption+ needs to access your current location to work correctly.'**
  String get locationDenied;

  /// Service location denied
  ///
  /// In en, this message translates to:
  /// **'Gps is disabled. \nAppimoption+ needs to access your current location to work correctly.'**
  String get gpsDisabled;

  /// open settings for location permission
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get openSettings;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'New Trip'**
  String get newTrip;

  /// Remote work
  ///
  /// In en, this message translates to:
  /// **'Remote work'**
  String get remote_work_title_text;

  /// Watch my telecommuting
  ///
  /// In en, this message translates to:
  /// **'Watch my telecommuting'**
  String get remote_work_watch_telecommuting_text;

  /// Working remotely today
  ///
  /// In en, this message translates to:
  /// **'Working remotely today'**
  String get remote_work_working_remotely_today_text;

  /// Full time
  ///
  /// In en, this message translates to:
  /// **'Full time'**
  String get remote_work_report_full_time_text;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'My telecommuting'**
  String get mytelecommuniting;

  /// No campaigns are currently available
  ///
  /// In en, this message translates to:
  /// **'We are in a new accumulation period; register your trips in Appimotion+ and view your points here'**
  String get points_view_error_load_campaigns_text;

  /// Current campaigns
  ///
  /// In en, this message translates to:
  /// **'Current campaigns'**
  String get points_view_campaign_title_text;

  /// Upcoming campaigns
  ///
  /// In en, this message translates to:
  /// **'Upcoming campaigns'**
  String get points_view_soon_campaign_title_text;

  /// No description provided for @custom_card_campaign_points_dates_text.
  ///
  /// In en, this message translates to:
  /// **'{dateStart} - {dateEnd}'**
  String custom_card_campaign_points_dates_text(
      Object dateEnd, Object dateStart);

  /// No description provided for @custom_card_campaign_points_redeem_text.
  ///
  /// In en, this message translates to:
  /// **'You can redeem them until'**
  String get custom_card_campaign_points_redeem_text;

  /// Available points
  ///
  /// In en, this message translates to:
  /// **'Available points'**
  String get custom_card_campaign_available_points_text;

  /// Redeemed
  ///
  /// In en, this message translates to:
  /// **'Redeemed'**
  String get custom_card_campaign_points_redeemed_text;

  /// Accumulated
  ///
  /// In en, this message translates to:
  /// **'Accumulated'**
  String get custom_card_campaign_points_accumulated_text;

  /// Campaign ended
  ///
  /// In en, this message translates to:
  /// **'Campaign ended'**
  String get custom_card_campaign_points_campaign_ended_text;

  /// Redeem
  ///
  /// In en, this message translates to:
  /// **'Redeem'**
  String get campaign_details_view_button_redeem_text;

  /// You have successfully redeemed your points!
  ///
  /// In en, this message translates to:
  /// **'You have successfully redeemed your points!'**
  String get award_controller_dialog_view_title_text;

  /// Campaign ended
  ///
  /// In en, this message translates to:
  /// **'Campaigns'**
  String get custom_list_tile_redeem_points_appbar_text;

  /// Campaign ended
  ///
  /// In en, this message translates to:
  /// **'Prizes you can redeem!'**
  String get custom_list_tile_redeem_points_title_text;

  /// Are you sure to redeem your points for this award?
  ///
  /// In en, this message translates to:
  /// **'Are you sure to redeem your points for this award?'**
  String get custom_list_tile_redeem_points_dialog_text;

  /// All fields are required
  ///
  /// In en, this message translates to:
  /// **'All fields are required'**
  String get custom_dialog_start_route_error_validation_text;

  /// No route
  ///
  /// In en, this message translates to:
  /// **'There is no marked road for this type of vehicle in your city. But we can show you another alternative.'**
  String get trip_transport_menu_no_route_title_text;

  /// Show map
  ///
  /// In en, this message translates to:
  /// **'Show map'**
  String get trip_transport_menu_show_map_text;

  /// Show trip information
  ///
  /// In en, this message translates to:
  /// **'Show trip information'**
  String get trip_transport_menu_show_trip_information_text;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Starting point'**
  String get startingPoint;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Destination'**
  String get destination;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'I\'m on a business route'**
  String get businessRoute;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'You are already on the route'**
  String get youarealready;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Route'**
  String get route;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Updated vehicle'**
  String get updatedvehicle;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Cancel reservation'**
  String get cancelreservation;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Vehicle modification'**
  String get vehiclemodification;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Meeting point'**
  String get meetingpoint;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'My reservation details'**
  String get detailsforyourreservation;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get time;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Text chat'**
  String get textchat;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'You are in the vehicle of'**
  String get youareinvehicle;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'No hay usuarios disponibles'**
  String get useravailable;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'The driver has not yet started the trip.'**
  String get notyetstarted;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Send a message'**
  String get sendmessage;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'You must be at least 16 years old.'**
  String get yearsold;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Arrive'**
  String get arrive;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Error when ending the trip'**
  String get errorEndingTrip;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'The trip could not be completed. Please try again.'**
  String get messageErrorEndingTrip;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'I am with the driver'**
  String get withDriver;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'End Trip'**
  String get endTrip;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Where do you want to go?'**
  String get whereDoUWantGo;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'You Finish Your Trip!'**
  String get endTripCongrats;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Points'**
  String get points;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Processing of personal data'**
  String get processingofdata;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Developed by'**
  String get developby;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Trip Details'**
  String get tripDetails;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Publish'**
  String get publishButton;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Emissions Generated'**
  String get emissionsGenerated;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get start;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Start In Your Location'**
  String get startInYourLocation;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'End In Location'**
  String get endInLocation;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'We noticed that you did not finish the registration, please request a new code'**
  String get pleaseResentCode;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Loading Data'**
  String get loadingData;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Please Wait'**
  String get pleaseWait;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Something went wrong, try again'**
  String get somethingWentWrong;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'You cannot end your ride because the driver has already done so.'**
  String get youcannotendyouride;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Remember to select the \'I\'m with the driver\' option on your next carpooling trip.'**
  String get rememberselectdriver;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Ok'**
  String get ok;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get version;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'My Vehicles'**
  String get myvehicles;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Choose the vehicle you will use today'**
  String get choosethevehicleyouwillusetoday;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Available slots'**
  String get availableslots;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Departure time'**
  String get departuretime;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'slots'**
  String get slots;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Adds another vehicle'**
  String get addsanothervehicle;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Vehicle model'**
  String get vehiclemodel;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Vehicle color'**
  String get vehiclecolor;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'License plate'**
  String get licenseplate;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Vehicle type'**
  String get vehicletype;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Register Vehicle'**
  String get registervehicle;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Please enter your plate'**
  String get emptyTextFieldPlate;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Please enter the available slots'**
  String get emptyTextFieldSlots;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Please select vehicle color'**
  String get emptyPickerColor;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'The availability of your vehicle must be numeric.'**
  String get errorAlertRegisterVehicle;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'The plate format is incorrect. It should be three letters followed by three numbers.'**
  String get errorInPlate;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'The number of available slots must be between 1 and 4.'**
  String get errorInSeats;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Please enter a model'**
  String get emptyTextFieldModel;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Select a time'**
  String get selectAnHour;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Please do not forget to select the availability number.'**
  String get errorInSelectAnHour;

  /// Upgrade your vehicle
  ///
  /// In en, this message translates to:
  /// **'Upgrade your vehicle'**
  String get update_vehicle_title_text;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Requests'**
  String get requests;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get accepted;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get rejected;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get accept;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get reject;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get duration;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Fuel'**
  String get fuel;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Carpooling'**
  String get carpooling;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Your request has been\n'**
  String get requestCarpoolingTitle;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'sent to'**
  String get requestCarpoolingBody;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get distance;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Hours'**
  String get hours;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'You reported remote work'**
  String get youreportedremotework;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Also include breaks'**
  String get hoursofrest;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Indicators for remote work'**
  String get indicatorsforremotework;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Begin'**
  String get begin;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get finish;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Finished your remote work'**
  String get finishedyourremotework;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Details for your remote work'**
  String get detailsforyourremotework;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'There is already a trip at that time.'**
  String get activetelework;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'The total hours cannot be 0.'**
  String get totalhourscannot;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete the teleworking?'**
  String get areyousureyouwanttodeletethetrip;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Trip cancelled successfully'**
  String get tripcancelledsuccessfully;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Bad Request'**
  String get badRequest;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Not Found'**
  String get fotfound;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Server Error'**
  String get servererror;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Appimotion Plus needs your location for registration, access, and subsequent use for the purpose and goal of materializing the function of the mobile application, which is to manage employee trips in such a way that sustainable mobility strategies can be generated. Background location information will only be activated when starting a trip, regardless of the mode of transportation.'**
  String get termConditionsMessage;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Using your location within the APP'**
  String get termConditionsMessageTitle;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Travel history'**
  String get travelhistory;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'there is no travel history'**
  String get noTravelHistory;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'accumulated'**
  String get accumulated;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get finished;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Start date'**
  String get startdate;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'End date'**
  String get enddate;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Start at your location'**
  String get startatyourlocation;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Account and Privacy'**
  String get accountprivacy;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get activity;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Recent Locations'**
  String get recentlocations;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Check your recent locations.'**
  String get checklocations;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Account Information'**
  String get accountinformation;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Terms of Use'**
  String get termsofuse;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacypolicy;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Understand what data is collected and used in Appimotion+. Read our terms of use and privacy policy.'**
  String get understandwhat;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get deleteaccount;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'If you delete your account, all your stored data will be erased, and the record cannot be undone permanently.'**
  String get ifyoudelete;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Would you like to delete your Appimotion+ account?'**
  String get wouldyoulike;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'This action cannot be undone'**
  String get thisaction;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Company bus'**
  String get companybus;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Application language'**
  String get languageoftheapp;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Confirmation'**
  String get confirmation;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete your account? This action can not be undone.'**
  String get areyousure;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get editprofile;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'My reservations'**
  String get myreservations;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'For security reasons, your session has expired. Please log in again to continue.'**
  String get expiredtoken;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Reserve'**
  String get reserve;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Could not be booked'**
  String get errorInReserve;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'My requests'**
  String get myrequests;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Frequently Asked Questions'**
  String get frequentlyaskedquestions;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logout;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'We are in the process of changing our points accumulation campaign. You will soon be able to see the ambassadors.'**
  String get ambassadorssubtitle;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Ambassadors'**
  String get ambassadors;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'There are no reservations available'**
  String get therearenoreservationsavailable;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Notice'**
  String get notice;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Still, you cannot complete telecommuting.'**
  String get youcannotcompletetelecommuting;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'At the moment you don\'t have any pending trips'**
  String get atthemomentyoudonthaveanypendingtrips;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'At the moment, you have no pending requests'**
  String get atpendingrequests;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Finance'**
  String get finance;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Supplies'**
  String get supplies;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get male;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get female;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Others'**
  String get others;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Nonbinary'**
  String get nonbinary;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Agender'**
  String get agender;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'My points'**
  String get mypoints;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Accumulated points'**
  String get accumulatedpoints;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'My favorite destinations'**
  String get myfavoritedestinations;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Favorite places not found'**
  String get favoriteplacesnotfound;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Destination added successfully'**
  String get destinationadded;

  /// Location name
  ///
  /// In en, this message translates to:
  /// **'Location name'**
  String get dialogs_favorite_trip_dialog_text;

  /// Location name
  ///
  /// In en, this message translates to:
  /// **'My house'**
  String get dialogs_favorite_trip_dialog_hint;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Technical support'**
  String get technicalsupport;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Do you have any problem to report?'**
  String get support_home_view_any_problem_text;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get electronicmail;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Terms and Conditions'**
  String get termsandconditions;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Dear User'**
  String get dearuser;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'THE USER IS ADVISED TO CAREFULLY READ THE FOLLOWING TERMS AND CONDITIONS OF USE. BY ACCESSING APPIMOTION, IT WILL BE UNDERSTOOD THAT THE USER IS ACCEPTING THE FOLLOWING TERMS AND CONDITIONS. '**
  String get termsandconditions1;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'BY ACCESSING AND USING THE SERVICES, YOU AGREE TO BE LEGALLY BOUND BY THESE TERMS AND CONDITIONS. IF YOU DO NOT ACCEPT THESE TERMS AND CONDITIONS, YOU MAY NOT ACCESS OR USE THE SERVICES.'**
  String get termsandconditions2;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'The 2.0 version of APPIMOTION is a technological development by SISTEMAS INTELIGENTES EN RED S.A.S. (hereinafter referred to as \'APPIMOTION\' or the \'Application\').'**
  String get termsandconditions3;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'APPIMOTION is a business information system (Mobile Application) that encourages the use of sustainable transportation modes by employees/associates/users (hereinafter \'User\' or Users\') of the organization to which they belong (hereinafter the \'Organization\'), contributing to the improvement of its sustainability indicators (Carbon Footprint, Equity Footprint, Quality of Life Footprint, and Energy Footprint) and therefore, it allows the Organization, likewise, to have easy access to information about its mobility and its contribution to sustainability through a Digital Platform.'**
  String get termsandconditions4;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Therefore, APPIMOTION does not offer transportation services under any circumstances and is not responsible for damages or harm caused to third parties through the use of a particular mode of mobility. In this sense, the user acknowledges and accepts that Appimotion is solely an application through which they can manage the execution of efficient and sustainable journeys from a certain place of origin to their destination, using tools such as, for example, carpooling that the application itself allows to coordinate. Consequently, the use of such application will allow the user to manage their trips, but at no time shall SISTEMAS INTELIGENTES EN RED S.A.S. as the owner of the application or any of the companies of the ISA Group, be responsible for any accident, damage, or incident occurring during the adopted journey, and in that sense, the user accepts that said application is a means to manage their routes but does not constitute or form part of the means of transportation as such. Therefore, each user assumes their responsibility for the use of the platform, and any incident occurring with the means of transportation must be claimed before the transportation means or the corresponding third party where applicable. For this reason, we invite the user to act responsibly and to comply with the respective regulations regarding the mode of mobility used, understanding that it is their decision and responsibility to travel or not in a certain mode of mobility. Additionally, the generation of reports resulting from the Application may only be used by the Organization to which the user belongs, in accordance with its policies and procedures, and does not oblige APPIMOTION regarding the delivery of prizes or incentives associated with the use of the application.'**
  String get termsandconditions5;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'These Terms and Conditions may be modified at any time by APPIMOTION, reserving the right to update, modify, or delete the information contained in the Application. However, SISTEMAS INTELIGENTES EN RED S.A.S. as the owner of the application, will comply with the protection of the personal data of the users, as data subjects, in compliance with the provisions of Law 1581 of 2012 and the regulations that modify, complement, or add to it.'**
  String get termsandconditions6;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'For the purposes of the above, the user may request the updating or modification of their data, in accordance with the personal data processing policy provided on the website https://sistemasinteligentesenred.com.co/, which the user declares to know and accept when using the application.'**
  String get termsandconditions7;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'The user\'s data will be used for the purposes derived from the use of the application, which allow them to be identified as a user of it, their origin and destination routes, and in general, for commercial, advertising, statistical, and other purposes necessary for the use of Appimotion. Thus, by accessing Appimotion and accepting these terms and conditions, the user also authorizes the processing of their personal data, in accordance with the aforementioned.'**
  String get termsandconditions8;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'These Terms and Conditions govern the access or use that you, as an individual, may make, from any city in Colombia, of services made available by APPIMOTION, as defined below.'**
  String get termsandconditions9;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'1. SERVICES'**
  String get services_header;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'APPIMOTION allows users to select from different modes of transportation according to their destination, find the real-time location of the route of the Organization to which they belong – if provided by said Organization -consult sustainability indicators for each mode of transportation on the route to be taken and accumulated indicators on their profile, calculate points earned and incentives according to the program defined by the Organization to which they belong – in case the Organization has designed the respective plan - share routes of their own vehicle and request it, among others. (hereinafter the \'Services\'). For more detail, other functionalities can be consulted in the User Manual.'**
  String get services1;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'TO ENABLE ALL FUNCTIONALITIES, THE USER MUST BE REGISTERED WITH A CORPORATE EMAIL FROM THE ORGANIZATION THAT HAS CONTRACTED THE SERVICES OF APPIMOTION. THEREFORE, AS LONG AS THE SERVICES ARE NOT CONTRACTED, THE USER WILL NOT HAVE ACCESS TO THE FUNCTIONALITIES OF THE APPLICATION. APPIMOTION RESERVES THE RIGHT TO RESTRICT/MODIFY THESE FUNCTIONALITIES.'**
  String get services2;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Subject to compliance with these Terms and Conditions, APPIMOTION grants a limited, non-exclusive, non-sublicensable, revocable, non-transferable license to the Application for: (i) access and use of APPIMOTION on your personal device(s) only in connection with your use of the Services; and (ii) access and use of any content, information, and related material that may be made available through the Services, in each case only for your personal, non-commercial use.'**
  String get services3;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'APPIMOTION reserves any rights not expressly granted in these Terms and Conditions.'**
  String get services4;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'You may not: (i) remove any copyright, trademark, or other proprietary notices from any part of the Services; (ii) reproduce, modify, prepare derivative works based upon the Services, distribute, license, lease, sell, resell, transfer, publicly display, publicly perform, transmit, stream; (iii) decompile, reverse engineer, or disassemble the Services, except as permitted by applicable law; (iv) link, mirror, or frame any part of the Services; (v) cause or launch any programs or scripts for the purpose of scraping, indexing, surveying, or otherwise data mining any portion of the Services or unduly burdening or hindering the operation and/or functionality of any aspect of the Services; or (vi) attempt to gain unauthorized access to or damage any aspect of the Services or its related systems or networks.'**
  String get services5;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'None of these Terms and Conditions nor your use of the Services transfer or grant you any rights: (i) in or to the Services, except for the limited license granted above on a temporary basis; or (ii) to use or reference in any manner APPIMOTION’s company names, logos, product and service names, trademarks, or service marks or those of its licensors, for commercial purposes.'**
  String get services6;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Considering that the Services are provided in connection with the business information system of the Organization to which you belong, said Organization may establish other terms of use of the Application, which are equally binding on users, for this reason, APPIMOTION may cancel a user\'s subscription upon request of the Organization to which they belong, without notification or compensation to the user. However, the specific conditions related to the use of the application provided here must be respected by the Organization and by each user. Additionally, once the user\'s relationship with the Organization to which they belong ends, their license will be terminated and any copy of information or content related to Appimotion will be requested from the USER through said Organization.'**
  String get services7;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'2. ACCESS'**
  String get access;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'The user is solely authorized to use their account and, therefore, is responsible for maintaining the confidentiality of any password. If the user becomes aware of any unauthorized access to their account, attempted use of their password, or suspects any security breach, please contact us immediately.'**
  String get user_account1;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'APPIMOTION is not responsible for any loss arising from the unauthorized use of the user\'s account.'**
  String get user_account2;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'The user shall not create or use, under their own identity or under the identity of a third party, any account other than the one initially created.'**
  String get user_account3;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'For transparency, improvement of information accuracy, or prevention or detection of fraud, APPIMOTION may establish mechanisms to verify the information provided in the user\'s profile or any type of entered information.'**
  String get user_account4;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Therefore, for the use of certain Services, conditions may be established or certain behaviors may be required of Users, for example, but not limited to, the use of QR codes, the parameterization of speeds and acceleration with reasonable standards.'**
  String get user_account5;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'The detection of inappropriate use of the Application or manipulation of established controls may result in the cancellation of the account, or loss of points or prizes, or the consequences established by the Organization to which the user belongs, as well as the contractual and legal consequences established for the inappropriate use of information and manipulation of the tool.'**
  String get user_account6;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'3. COPYRIGHT AND TRADEMARK PROTECTION'**
  String get rights_and_protection1;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'APPIMOTION makes available to the User a series of information accessible through the Application.'**
  String get rights_and_protection2;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'These materials and documents are regulated by this policy and by applicable regulations, which consist partly of the reproduction of the information provided by the user and partly of information processed, elaborated, and developed by APPIMOTION. Regarding this latter part, there are copyright rights in favor of APPIMOTION.'**
  String get rights_and_protection3;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'All information, texts, graphics, presentation and design of the APPIMOTION application, as well as the software, source codes, and in general the computer program that constitutes and supports APPIMOTION, are protected by Copyright according to national legislation and international standards and may not be used by the user or the Organization to which they belong, without the corresponding authorizations; otherwise, SISTEMAS INTELIGENTES EN RED S.A.S., will be empowered to take the corresponding legal actions to ensure respect for and effective use of those rights and the compensations and damages that may arise.'**
  String get rights_and_protection4;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'All distinctive signs of APPIMOTION (trademarks, logos, buttons, color combinations, presentation of content and its structure, buttons or banners) enjoy trademark protection. Therefore, none of the aforementioned elements may be reproduced, communicated, distributed, copied, used, transmitted, sold, or commercialized in any way without the prior written authorization of APPIMOTION or SISTEMAS INTELIGENTES EN RED S.A.S.'**
  String get rights_and_protection5;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'In no case should it be understood that APPIMOTION grants or guarantees licenses for the use of its distinctive signs or copyrights.'**
  String get rights_and_protection6;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'APPIMOTION, through the APPIMOTION application, offers the most updated version of information, according to the different sources that generate it. For this reason, APPIMOTION suggests using the contents of APPIMOTION as a general reference.'**
  String get rights_and_protection7;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'4. OPERATION AND EFFECTIVENESS \nOF THE CONNECTION SYSTEM'**
  String get system_connection_header;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'APPIMOTION reserves the right to make changes and modifications of any kind and is not responsible for delays, failures, errors, suspensions, or inconveniences in the communication or connection system for the time it takes for the corresponding update, modification, or change to take effect.'**
  String get system_connection1;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Additionally, the user is responsible for obtaining access to the necessary data network to use the Services and for the costs associated with the use of such data network. In this sense, the user will bear the costs, fees, and charges for access and use of the data network to use the application. Therefore, the user is responsible for acquiring and updating compatible hardware or devices necessary to access and use the Services and Applications and any updates thereof.'**
  String get system_connection2;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'APPIMOTION does not guarantee that the Services, or any part thereof, will function on any particular hardware or device. Additionally, the Services may be subject to dysfunctions or delays inherent to the use of the Internet and electronic communications available to or accessible by the user.'**
  String get system_connection3;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'5. LIABILITY EXCLUSION'**
  String get exclusion_of_liability_header;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'APPIMOTION makes its best efforts to implement computer security measures, however, it is not responsible contractually or extracontractually for the consequences that the use of APPIMOTION may entail for the User, including, but not limited to, actions of viruses, worms, Trojan horses, hackers, spyware, or damage to their equipment, alterations to the computer system, electronic documents, or user files.'**
  String get exclusion_of_liability1;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'APPIMOTION and/or SISTEMAS INTELIGENTES EN RED S.A.S. SHALL NOT BE LIABLE FOR INDIRECT DAMAGES, INCLUDING LOST PROFITS, DATA LOSS, PERSONAL INJURY, OR PROPERTY DAMAGE, NOR FOR RELATED DAMAGES, OR IN CONNECTION WITH, OR OTHERWISE ARISING FROM ANY USE OF THE SERVICES.'**
  String get exclusion_of_liability2;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Additionally, the user agrees to indemnify and hold harmless APPIMOTION and/or SISTEMAS INTELIGENTES EN RED S.A.S. and its administrators, directors, employees, and contractors for any claim, demand, loss, liability, and expense (including attorney\'s fees) arising from: (i) The user\'s use of the services or goods obtained through Appimotion; (ii) The breach or violation of any of these Terms and Conditions; (iii) The use of the information included by the user in their User Content when accessing or using Appimotion.'**
  String get exclusion_of_liability3;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'6. USER COMMITMENTS \nAND OBLIGATIONS'**
  String get commitments_and_obligations_header;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'It is the user\'s commitment and responsibility to follow step by step and accurately the instructions, procedures, and requirements communicated by APPIMOTION. If not followed faithfully and accurately, APPIMOTION will not be responsible for the agility, result, response, development, or effects of the services and instructions communicated or provided through APPIMOTION.'**
  String get commitments_and_obligations1;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'The User must at all times respect the law, morals, and good customs while using the APPIMOTION application, and therefore this Application and its content may not be used in any way for illicit purposes, contrary to the legitimate interest of APPIMOTION, good faith, contrary to morals, or that in any way may limit, infringe or violate the rights of third parties. Nor may the user perform acts or actions that affect the functionality of APPIMOTION, overload it, deteriorate, damage, or in any way prevent its normal operation.'**
  String get commitments_and_obligations2;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'The User may only access the contents of the APPIMOTION application as indicated and in accordance with the instructions of APPIMOTION. The user must always respect intellectual property rights (copyright and industrial property rights) by using the information only for informational purposes and, under no circumstances, may the user use the content of the page for profit-making purposes or seek to reproduce the information.'**
  String get commitments_and_obligations3;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'7. SHARED VEHICLE'**
  String get shared_vehicle_header;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'APPIMOTION allows the user, as a driver, to add or remove routes with their respective stations and, as a passenger, to request a seat, among other functionalities.'**
  String get shared_vehicle1;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Users of this functionality understand that the driver and the passenger or third parties are solely responsible for any damage to property or persons that may occur or be part of the use of the transportation services employed by them, and that these are not the responsibility of APPIMOTION-SISTEMAS INTELIGENTES EN RED S.A.S. or the Organization to which the user belongs. Therefore, all users of this service are encouraged to be responsible for conducting technical-mechanical inspections, as necessary for vehicle maintenance, and to have valid insurance.'**
  String get shared_vehicle2;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Nor of the organization to which the user belongs. Therefore, all users of this service are invited to be responsible for carrying out the necessary technical-mechanical reviews for vehicle maintenance and to keep their respective insurance policies up to date.'**
  String get shared_vehicle3;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'The user, as a driver, has the obligation to publish trips in which there is a real intention to travel, and the user, as a passenger, has the corresponding obligation to request a seat in which there is also a real intention to travel.'**
  String get shared_vehicle4;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'To be a user in any of the conditions detailed here, users must belong to the organization to which the Application is registered.'**
  String get shared_vehicle5;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Next, it is suggested to follow the following safe behaviors'**
  String get safety_tips;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'• Do not make seat requests for trips with inaccurate information.'**
  String get safety_tips1;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'• Do not travel while under the influence of alcohol.'**
  String get safety_tips2;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'• Respect traffic rules and speed limits.'**
  String get safety_tips3;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'• Do not travel in an overcrowded vehicle.'**
  String get safety_tips4;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'• Report unsafe behaviors to authorities immediately.'**
  String get safety_tips5;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'• Avoid transporting hazardous, flammable, and/or illegal substances.'**
  String get safety_tips6;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'• Keep a first aid kit handy.'**
  String get safety_tips7;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'• Keep contact information for a family member or friend for emergency cases.'**
  String get safety_tips8;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'• Have a list of emergency hotline numbers.'**
  String get safety_tips9;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'APPIMOTION, at the request of the Organization to which the user belongs, may cancel the Services of users, at its discretion or at any time, for non-compliance with the terms and conditions detailed here.'**
  String get cancellation_policy1;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Likewise, APPIMOTION reserves the right to suspend or cancel the user\'s account if it is found to be used by the user for commercial, professional, profit-making purposes, inappropriately, or contrary to what is established in these terms and conditions, or when it is used outside of the Organization to which it belongs.'**
  String get cancellation_policy2;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'8. THE RELATIONSHIP BETWEEN APPIMOTION\n AND THE USER'**
  String get relationship;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'For all legal purposes, the relationship between the User and APPIMOTION will be governed by these Terms and Conditions, by those communicated in a timely manner through APPIMOTION to the user or by any means, and by the Colombian regulations that are applicable.'**
  String get relationship_with_APPIMOTION;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'APPIMOTION and the user expressly submit to the jurisdiction and competent Courts of the city of Medellín, Colombia.'**
  String get jurisdiction_clause;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'In the event that the service is provided outside the Colombian territory, the applicable regulations and competent jurisdiction will be agreed upon in each case between the Parties, which will be defined in the contract signed between them.'**
  String get international_service_clause;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'In no case does APPIMOTION respond for inaccuracies in the information provided by the user, not even regarding the verification of the correspondence of the user with the identity and data declared.'**
  String get accuracy_of_information_clause;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'APPIMOTION reserves the right to remove, suspend, limit, or prevent access to APPIMOTION when technical difficulties arise, or due to events that, in its opinion, diminish, affect, or nullify the security levels adopted for the proper functioning of said application.'**
  String get right_to_suspend_clause;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'9. NOTIFICATIONS'**
  String get notification;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'APPIMOTION may notify the user of any updates, through a general notification in the Services or by sending an email to the email address registered in the user\'s account. The user can contact APPIMOTION via the following email: info@appimotion.com'**
  String get notification_content;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'10. TREATMENT OF PERSONAL DATA\n AND INFORMATION - APPIMOTION'**
  String get tratamien;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'APPIMOTION is a technological development whose current owner is SISTEMAS INTELIGENTES EN RED S.A.S. (hereinafter referred to as \'APPIMOTION\' or the \'Application\').'**
  String get tratamien1;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'For the purpose of compliance with Personal Data Protection legislation and ensuring the correct use and treatment of personal data, pursuant to Law 1581 of 2012 and the regulations that modify, complement, or add to it, SISTEMAS INTELIGENTES EN RED S.A.S. is the Controller and Processor of the Personal Data of which the user is the owner. Accordingly, the user acknowledges and accepts that, by accessing the services of Appimotion, they authorize the processing of their personal data for statistical, informational, advertising purposes, and in general, those required for the proper use of the service. Likewise, the user declares that they are aware of and accept the Personal Data Treatment Policy of SISTEMAS INTELIGENTES EN RED S.A.S., with which they express their agreement, as well as with these terms and conditions. In said policy, the user can learn about the channels enabled for the handling of their inquiries or claims arising from the processing of their personal data, as well as the purposes of such processing, their protection, and the rights granted to them as the information owner.'**
  String get tratamien2;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'For customers of the service located outside the Colombian territory, the aforementioned regulations will be applied to comply with national legislation regarding the processing of personal data of customers of SISTEMAS INTELIGENTES EN RED S.A.S. However, the PARTIES will also define the specific conditions applicable to the CLIENT\'s legislation, which will be established in the contract signed between them. \nYour privacy is important, so please take a moment to review these terms and conditions.'**
  String get tratamien3;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'11. PERSONAL DATA - SPECIFIC ASPECTS.'**
  String get additional;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'To access APPIMOTION and use the Services, the user must voluntarily and freely provide their accurate, sensitive (in exceptional cases), and/or non-sensitive personal identification data, such as: names, surnames, identification, age, gender, telephone, physical and electronic address, country, city, and other data that may be used in the account registration process.'**
  String get additional_content1;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Thus, APPIMOTION may obtain the following data, which may vary depending on the specific needs for data collection, technological facilities, the nature of the services to be provided, among others; information that may be stored and/or processed on servers located in data centers, whether owned or contracted with third parties, located in different countries, provided that compliance with the guidelines for data transmission and transfer is ensured under legally established parameters.'**
  String get additional_content2;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'In accordance with the above, the data mainly requested by the Data Controller and/or Processor mentioned above may include the following, among others:'**
  String get text1;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'• General Identification Data of the user.'**
  String get text2;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'• Location Data.'**
  String get text3;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'• Socioeconomic Content Data.'**
  String get text4;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'• Sensitive Data: biometric data, including images, photographs, videos, voices and/or sounds, fingerprints, among others.'**
  String get text5;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'• Other data: Users\' IP addresses through cookies, information on transactions and activities related to the services.'**
  String get text6;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'• Information and personal data collected through surveys or other market research methods.'**
  String get text7;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'• Information required to address requests or claims from users or third parties.'**
  String get text8;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'12. PURPOSES FOR THE PROCESSING\n OF PERSONAL DATA.'**
  String get purpose;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Private information and/or personal data of the data subjects are intended to be processed for the fulfillment of the purpose for which the user provided the personal data.'**
  String get purpose_content1;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'However, we may automatically receive and record information in our server logs from the user\'s browser, including their IP address, their device\'s name, the type and version of their web browser, referral addresses, among others.'**
  String get purpose_content2;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'There may be circumstances in which we may need to disclose personal information of our data subjects, such as: Employing other companies to perform functions on our behalf, such as support and maintenance of the Application, providing service to the User, sending email and correspondence, processing transactions or Application functionalities, contracting servers located inside or outside the Country (Colombia), requirements from authority or other functions necessary for APPIMOTION. However, in such cases, we require these third parties to use the information properly and protect it, in accordance with the applicable regulations.'**
  String get purpose_content3;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'The obligations included in these practices regarding the care or handling that the Data Controller must give to personal information do not apply when the information is required by a public or administrative entity exercising its legal functions or by court order.'**
  String get purpose_content4;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'By using APPIMOTION, additionally, the user authorizes the Data Controller to process this data for the following purposes: complying with the Application Services; generating reports for the User\'s Organization regarding the Application Services; determining their usage habits of the Application, both its functionalities (for example, but not limited to: location, prize redemption, routes, among others) and the mobile platform and browser they use (for example, but not limited to: time of use of the Application, browser or mobile platform used, Services used, Application queries, device IP address, cookie information, among others); conducting market and/or statistical analysis and/or segmentation; sending messages or information with business, commercial, advertising, promotional content, newsletters, event invitations; offering products and/or services, opinions about them; exchanging data with third parties and/or suppliers; providing functions and services related to user preferences, location, and preferences; linking third parties to the activities carried out, such as sharing a news, event, or situation, commenting on it, emailing it to a third party, indicating that it is liked or interesting so that their contacts/friends can see it on the social networks in which the User is registered, in internal operations, including problem-solving, data analysis, research, development, and improvement of the Application; allowing auditors or third parties access to the information and personal data to carry out internal or external audit processes inherent to the commercial activity being carried out; and in general, sending information regarding APPIMOTION and/or with APPIMOTION. In particular, we will be contacting the user through the email registered in the application, so the latter accepts and consents to receive communications through this medium, including, but not limited to: message notifications; information about Services, current promotions and prizes, and new and existing features provided directly or indirectly through the application. If the user does not wish to receive any of these communications, they may unsubscribe from the subscription list, but in such case, they will not have complete information about the application.'**
  String get purpose_content5;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Additionally, APPIMOTION uses georeferencing systems for the execution of some of the Services, as well as the collection of the IP address or mobile device terminal for the purpose of identifying and collecting information related to the use of the Application, so with the use of APPIMOTION, the user authorizes the processing of this data by the user, in accordance with the data processing policies of the Data Controller or georeferencing system providers.'**
  String get purpose_content6;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Additionally, to preserve the integrity of our databases, we are required to retain user information for the time of existence of the society(ies) to which the patrimony is transferred as a result of a corporate reorganization, if carried out, and in any case, for as long as the applicant is a user of the service. However, the user may request the revocation of their personal data, provided that there is no legal or contractual obligation requiring them to remain in said database.'**
  String get purpose_content7;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Finally, the User\'s Organization may provide us with data listed in their profile, so any rights over such data will be validated with said Organization.'**
  String get purpose_content8;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'APPIMOTION may, for the purpose of transparency, improving accuracy, or preventing or detecting fraud, establish mechanisms to verify the information provided in the user\'s profile or any type of information entered by them.'**
  String get purpose_content9;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'13. KNOWLEDGE, UPDATING AND\n RECTIFICATION OF PERSONAL INFORMATION'**
  String get knowledge_update;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'The data subject has rights provided for in the Constitution and in the law, especially the right to know, update, rectify, and delete their personal information, as well as the right to revoke the consent given for the processing of personal data, provided that there is no legal or contractual obligation requiring the user to remain in the databases of the Data Controller and Processor.'**
  String get knowledge_update_content1;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'For these purposes, the user may contact the channels provided by APPIMOTION, especially the email tratamientodedatos@sier.com.co'**
  String get knowledge_update_content2;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'INTELLIGENT SYSTEMS ON RED S.A.S. For these purposes, it is the person responsible and in charge of processing the personal data of Appimotion users. In particular, the User has the right to'**
  String get data_rights;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'• Conocer, actualizar y rectificar sus datos personales frente a los Responsables del Tratamiento o Encargados del Tratamiento. Este derecho se podrá ejercer, entre otros frente a datos parciales, inexactos, incompletos, fraccionados, que induzcan a error, o aquellos cuyo tratamiento esté expresamente prohibido o no haya sido autorizado.'**
  String get data_rights_content1;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'• Solicitar prueba de la autorización otorgada al Responsable del Tratamiento, de conformidad con los lineamientos previstos en la ley. Para el caso de Appimotion, la autorización del usuario es otorgada con el acceso a la aplicación y la aceptación de los presentes términos y condiciones, lo cual acepta expresamente el usuario.'**
  String get data_rights_content2;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'• Ser informado por el Responsable del Tratamiento o el Encargado del Tratamiento, previa solicitud, respecto del uso que le ha dado a sus datos personales.'**
  String get data_rights_content3;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'• Presentar ante la Superintendencia de Industria y Comercio quejas por infracciones a lo dispuesto en la ley 1581 de 2012 y las demás normas que la modifiquen, adicionen o complementen, de acuerdo con el procedimiento establecido para el efecto.'**
  String get data_rights_content4;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'• Revocar la autorización y/o solicitar la supresión del dato cuando en el Tratamiento no se respeten los principios, derechos y garantías constitucionales y legales. La revocatoria y/o supresión procederá cuando no exista un deber legal o contractual de permanecer en las bases de datos del Responsable y Encargado de los datos o cuando la Superintendencia de Industria y Comercio haya determinado que, en el Tratamiento, el Responsable o Encargado han incurrido en conductas contrarias a la ley y a la Constitución;'**
  String get data_rights_content5;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'• Acceder en forma gratuita a sus datos personales que hayan sido objeto de Tratamiento, previa solicitud al Responsable, en los términos de la normatividad vigente que le sea aplicable.'**
  String get data_rights_content6;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'The process of withdrawing a database will comply with the legal terms for this purpose, so the Services will be active until the respective request is perfected within the systems of the Controller and Data Processor.'**
  String get withdrawal_process;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'The owner of the personal data accepts and acknowledges that this authorization will be valid from the moment in which, as a user, he/she accepts the use of Appimotion and during the time in which SISTEMAS INTELIGENTES EN RED S.A.S. carries out the activities inherent to its corporate purpose and/or until the owner of the data requests the revocation of the authorization on them, as long as there is no legal or contractual duty to remain in said database. In any case, the user recognizes and accepts that it is necessary to have their personal data to allow compliance with legal and/or contractual obligations by SISTEMAS INTELIGENTES EN RED S.A.S., especially in accounting, fiscal and tax matters, throughout the time necessary to address the provisions applicable to the matter in question, the administrative, accounting, fiscal, legal and historical aspects of the information, as well as any event provided for by law.'**
  String get authorization_validity;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'INTELLIGENT SYSTEMS ON RED S.A.S. may unilaterally change its privacy policy and use of personal data. For the purposes of the above, it will publish any modification to said policy on its website.'**
  String get privacy_policy_update;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'14. EXERCISE OF RIGHTS'**
  String get exercise;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Law 1581 of 2012 and the regulations modifying, complementing, or adding to it aim to provide every individual who is the holder of personal data with a set of guarantees for the protection of their personal information.'**
  String get exercise_rights;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'In this regard, for the exercise of the rights of the data subjects, those who may exercise them according to the parameters established in Law 1581 of 2012 and the regulations modifying, complementing, or adding to it are as follows: the data subjects, their heirs, their representative or attorney-in-fact, or persons acting on behalf of or for another.'**
  String get exercise_rights_detail;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'When the request is made by a person other than the data subject and it is not accredited that the same acts on behalf of the latter, it will be considered as not submitted. Therefore, such requests must be accompanied by the corresponding support, which allows evidencing the authority granted by law or by the data subject to these third parties.'**
  String get exercise_rights_detail2;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'For inquiries, complaints, claims, or to exercise the user\'s rights, you can contact us via email at: tratamientodedatos@sier.com.co; or call the following number: (57) 320 10 58 or submit your request at Carrera 64 C No. 72 - 58 Floor 3 Medellín, during business hours from Monday to Thursday from 7:30 a.m. to 5:00 p.m. and Fridays until 4:30 p.m.'**
  String get contact_information;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'15. VERACITY OF INFORMATION'**
  String get veracity;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'SISTEMAS INTELIGENTES EN RED S.A.S. assumes that the information obtained for the processing of the user\'s personal data has been provided voluntarily and is truthful, so this company will not be liable for the inaccuracy of the information provided by the user. When the user uses APPIMOTION, they agree to provide updated and complete information. In the event that the information is not true, truthful, or is outdated or incomplete in any aspect, SISTEMAS INTELIGENTES EN RED S.A.S., as the Controller and Processor of the data, may terminate the Services provided to the user.'**
  String get veracity_information;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Individuals under 18 years of age may not register as users of APPIMOTION. To comply with this condition, APPIMOTION may take the necessary and proportional measures to ensure this.'**
  String get veracity_information2;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'16. PLATFORM MAINTENANCE'**
  String get maintenance;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'SISTEMAS INTELIGENTES EN RED S.A.S. may perform maintenance on the platform when required, to improve its use or to address failures or disruptions in its availability. In such events, the company will make its best effort to provide prompt and timely solutions to these issues, minimizing their impact on the user. However, these situations cannot be exploited by the user to demand compensation or any economic recognition, as they correspond solely to necessary maintenance or attention to issues presented in the application.'**
  String get maintenance_information;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'In compliance with Law 1581 of 2012 and the regulations modifying, complementing, or adding to it, SISTEMAS INTELIGENTES EN RED S.A.S. (hereinafter THE COMPANY) has implemented mechanisms to protect the information of the holders of the personal data that rest in its databases. For this purpose, when accessing the service provided by the COMPANY, users of this application declare that they are aware of the Personal Data Processing Policy of APPIMOTION, provided at: Data Protection Policy - Intelligent Network Systems (sier.com.co)'**
  String get compliance_with_law;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'In accordance with the foregoing, the user declares that this application is a technological development of THE COMPANY and authorizes the latter, as DATA PROCESSOR AND CONTROLLER, to process their data, for the following purposes, set forth in its Terms and Conditions of Use:'**
  String get user_declaration;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'\"(...) comply with the Application Services; generate reports for the Organization to which the user or holder of the personal data belongs (if applicable), regarding the Application Services; determine the usage habits of the Application, both its functionalities and the mobile platform and browser used (for example, but not limited to: time spent using the Application, the browser or platform used, the Services utilized, Application queries, device IP address, cookie information, among others); conduct market and/or statistical analysis and/or segmentation; send messages or information with business, commercial, advertising, promotional content, newsletters, event invitations; offer products and/or services, opinions on these; exchange data with third parties and/or providers; provide functions and services related to user tastes, location, and preferences; link third parties to the activities carried out, such as sharing news, events, or situations, commenting on them, sending them by email to a third party, indicating that they are of interest or liking so that their contacts/friends can see them on the social networks in which the User is registered, in internal operations, including problem-solving, data analysis, research, development, and improvement of the Application; allow access to information and personal data to auditors or third parties to carry out internal or external audit processes inherent to the commercial activity being developed; and in general, send information related to APPIMOTION and/or with APPIMOTION (...)\" as well as to transmit or transfer data, when necessary, in compliance with Colombian legal parameters;'**
  String get user_declaration_detail;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'In addition, APPIMOTION uses georeferencing systems for the execution of some Services, as well as the collection of the IP address or mobile device terminal for the purpose of identifying and collecting information related to the use of the Application, so, with the use of APPIMOTION, the user authorizes the processing of this data by the user, in accordance with the data processing policies of the Controller or georeferencing system providers. Additionally, to preserve the integrity of our databases, it is required that we retain the user\'s information for the time of existence of the company(ies) or when applicable, to which the assets are transferred, on the occasion of a corporate reorganization, if carried out and in any case, for as long as the applicant is a user of the service. However, the user may request the revocation of their personal data, provided that there is no legal or contractual obligation that requires them to remain in said database.'**
  String get user_declaration_note;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'As the user of the application and the holder of the information, you have the right to know, update, and rectify your personal data and, only in cases where it is appropriate, in accordance with current legal guidelines, to delete them or revoke the authorization granted for their processing.'**
  String get user_rights;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'If you wish to make any inquiries or complaints related to the processing of your personal data, you can visit the website portal https://sier.com.co/contactenos/ or write to the email tratamientodedatos@sier.com.co. You can also call the hotline (57) 320 10 58 or submit your request to Carrera 64 C No. 72 – 58 Floor 3, Medellín, during business hours from Monday to Thursday from 7:30 a.m. to 5:00 p.m. and Fridays until 4:30 p.m.'**
  String get user_support;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Search and add destination'**
  String get searchandadddestination;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Search and add destination'**
  String get searchlocation;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Recent destinations'**
  String get recentdestinations;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'search results'**
  String get searchresults;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'search'**
  String get search;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'en'**
  String get dateFormat;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'The user was successfully edited.'**
  String get theuserwassuccessfullyedited;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Successful edition'**
  String get successfuledition;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Trip deleted'**
  String get tripdeleted;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Error: Service Unavailable'**
  String get servicionodisponible;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'There is already an active telecommuting.'**
  String get thereisalreadyanactivetelecommuting;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'The date of birth must be between 15 and 70 years ago.'**
  String get birthdatealert;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'The date format must be DD/MM/YYYY.'**
  String get birthdatealert2;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Indicators of my journey'**
  String get indicatorsofmyjourney;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get minutes;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'To invite passengers'**
  String get toinvitepassengers;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Next passenger'**
  String get nextpassenger;

  /// Company bus reserved
  ///
  /// In en, this message translates to:
  /// **'Company bus reserved'**
  String get reservations_business_route_details_title_text;

  /// Carpooling
  ///
  /// In en, this message translates to:
  /// **'Carpooling'**
  String get trip_carpooling_driver_list_title_text;

  /// Routes available today
  ///
  /// In en, this message translates to:
  /// **'Routes available for {selectedDate} find more routes by entering the filter.'**
  String trip_carpooling_driver_list_subtitle_text(Object selectedDate);

  /// No name
  ///
  /// In en, this message translates to:
  /// **'No name'**
  String get trip_carpooling_driver_body_name_text;

  /// Departure time
  ///
  /// In en, this message translates to:
  /// **'Available seats '**
  String get trip_carpooling_driver_body_available_slots_text;

  /// Departure time
  ///
  /// In en, this message translates to:
  /// **'Departure time'**
  String get trip_carpooling_driver_body_departure_time_text;

  /// Departure time
  ///
  /// In en, this message translates to:
  /// **'Departure date'**
  String get trip_carpooling_driver_body_departure_date_text;

  /// Departure time
  ///
  /// In en, this message translates to:
  /// **'Origin'**
  String get trip_carpooling_driver_body_origin_text;

  /// Departure time
  ///
  /// In en, this message translates to:
  /// **'Destination'**
  String get trip_carpooling_driver_body_destination_text;

  /// Filter
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get trip_carpooling_driver_list_filter_title_text;

  /// Clear
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get trip_carpooling_driver_list_filter_clear_text;

  /// Date
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get trip_carpooling_driver_list_filter_date_text;

  /// Driver's name
  ///
  /// In en, this message translates to:
  /// **'Driver\'s name'**
  String get trip_carpooling_driver_list_filter_name_text;

  /// Driver's name
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get trip_carpooling_driver_list_filter_button_apply_text;

  /// Zone not available
  ///
  /// In en, this message translates to:
  /// **'Zone not available'**
  String get zones_controller_dialog_error_title_text;

  /// Zone not available
  ///
  /// In en, this message translates to:
  /// **'We regret to inform you that Appimotion+ is currently not available in your area. Consequently, the Carpooling and Business Route modules will be inaccessible.'**
  String get zones_controller_dialog_error_description_text;

  /// View route
  ///
  /// In en, this message translates to:
  /// **'View route'**
  String get custom_card_bus_list_view_route_text;

  /// Slots available
  ///
  /// In en, this message translates to:
  /// **'Slots available'**
  String get custom_body_card_bus_list_slots_available_text;

  /// Company bus reserved!
  ///
  /// In en, this message translates to:
  /// **'Company bus reserved!'**
  String get custom_reservation_dialog_title_text;

  /// Company bus reserved!
  ///
  /// In en, this message translates to:
  /// **'Remember to leave at'**
  String get custom_reservation_dialog_subtitle_text;

  /// Company bus reserved!
  ///
  /// In en, this message translates to:
  /// **'You will arrive at'**
  String get custom_reservation_dialog_arrive_text;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'When starting your trip, you will share data such as your name and vehicle information. Do you wish to continue?'**
  String get whenstartingyourtrip;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'At the moment, you have no telecommuting tasks pending.'**
  String get atpendingrequeststele;

  /// The current Language
  ///
  /// In en, this message translates to:
  /// **'Vehicle Registered'**
  String get registerVehicle;

  /// The location you are in does not currently have any branches.
  ///
  /// In en, this message translates to:
  /// **'The location you are in does not currently have any branches.'**
  String get exception_favorite_headquarter_services;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
