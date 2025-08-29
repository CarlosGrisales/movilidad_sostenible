// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get account_and_privacy_english_language => 'English';

  @override
  String get account_and_privacy_spanish_language => 'Spanish';

  @override
  String get global_telecommuting_text => 'Remote work';

  @override
  String get global_carpooling_text => 'Carpooling';

  @override
  String get global_business_route_text => 'Business Route';

  @override
  String get there_are_no_routes => 'There are no routes available';

  @override
  String get global_points_text => 'Points';

  @override
  String get global_timeout_exception =>
      'The request took too long to complete.';

  @override
  String get test => 'Log In';

  @override
  String get loginWithMicrosoft => 'Login';

  @override
  String get loginWithADFS => 'Login ADFS';

  @override
  String get appimotionAccount => 'Don\'t have an Appimotion account?';

  @override
  String get maintenancewindow =>
      'We are performing maintenance, sorry for the inconvenience. Please try again later.';

  @override
  String get recommendDistance => 'For this distance we recommend:';

  @override
  String get singUp => 'Sign up';

  @override
  String get bussinesEmail => 'Business Email';

  @override
  String get invalidEmail => 'Invalid email';

  @override
  String get pendingTrips => 'My upcoming trips';

  @override
  String get pending_trips_view_title_text => 'My pending trips';

  @override
  String pending_trips_view_subtitle_text(
      String originAddress, String destinationAddress) {
    return 'From: $originAddress \nTo: $destinationAddress';
  }

  @override
  String get pending_trips_view_address_text => 'Departure time:';

  @override
  String get pending_trips_view_date_text => 'Departure date';

  @override
  String get pending_trips_view_error_start_trip_text =>
      'We are sorry, but the trip cannot start yet. The scheduled date and time have not yet arrived.';

  @override
  String get reSend => 'Resend';

  @override
  String get verification => 'Verification';

  @override
  String get verificationMessage =>
      'You will receive a verification code to your business email address';

  @override
  String get verificationQuestion => 'Verification Message';

  @override
  String get popUpMessage =>
      'The code you entered is incorrect, please try again.';

  @override
  String get givenNames => 'Given names';

  @override
  String get lastName => 'Last Name';

  @override
  String get dateBirth => 'Date of birth';

  @override
  String get cellphone => 'Cell phone number';

  @override
  String get user_controller_delete_account_title => 'Successful Deletion';

  @override
  String get user_controller_delete_account_description =>
      'We\'re sorry to see you go';

  @override
  String get user_configuration_controller_code_send_text => 'Code sent';

  @override
  String get register_verification_code_error_validation_text =>
      'Please enter the complete code';

  @override
  String get register_form_first_information_gender_text => 'Gender';

  @override
  String get register_form_first_information_gender_picker => 'Select a gender';

  @override
  String get fieldswith => 'All fields with (*) are required';

  @override
  String get address => 'Residential address';

  @override
  String get register_form_work_information_headquarter_text => 'Main Office';

  @override
  String get register_form_work_information_work_zone_text => 'Work Zone';

  @override
  String get register_form_work_information_dependency_text => 'Dependency';

  @override
  String get register_form_work_information_work_days_text => 'Work Days';

  @override
  String get register_form_work_information_term_conditions_text => 'Accept ';

  @override
  String get register_form_work_information_term_conditions =>
      'terms and conditions';

  @override
  String get register_form_work_information_personal_data_text =>
      'I accept the use of ';

  @override
  String get register_form_work_information_personal_data => 'personal data';

  @override
  String get register_form_work_information_headquarter_picker =>
      'Select usual place of business';

  @override
  String get register_form_work_information_work_zone_picker => 'Select a zone';

  @override
  String get register_form_work_information_dependency_picker =>
      'Select the dependency';

  @override
  String register_form_work_information_days_picker(String days) {
    String _temp0 = intl.Intl.selectLogic(
      days,
      {
        'Mo': 'Monday',
        'Tu': 'Tuesday',
        'Wed': 'Wednesday',
        'Thur': 'Thursday',
        'Fri': 'Friday',
        'Sat': 'Saturday',
        'Sun': 'Sunday',
        'other': 'they',
      },
    );
    return '$_temp0';
  }

  @override
  String get register_form_work_information_error_days_worked =>
      'Please select days worked';

  @override
  String get register_form_transport_error_vehicles_selected =>
      'Please select a transport';

  @override
  String get usualTransport => 'Usual means of transport';

  @override
  String get errorMessage => 'An error has occurred, please try again';

  @override
  String get errorMessageCredentials =>
      'Sign up for Appimotion+ or correct your credentials';

  @override
  String get errorUserAlreadyRegister => 'Registered user, please log in';

  @override
  String get unknownError => 'Unknown Error';

  @override
  String get pleaseGivenNames => 'Please enter your name';

  @override
  String get pleaseLastName => 'Please enter your last name';

  @override
  String get pleaseBirthDate => 'Please enter your birth date';

  @override
  String get pleaseCellphone => 'Please enter your cellphone number';

  @override
  String get pleaseGender => 'Please select a gender';

  @override
  String get pleasePrefix => 'Please select a country prefix';

  @override
  String get direccionAlert => 'Please enter your residential address';

  @override
  String get zoneAlert => 'Please select a zone';

  @override
  String get dependenciaAlert => 'Please select a department';

  @override
  String get sedeAlert => 'Please select a headquarters';

  @override
  String get terminosCondicionesAlert =>
      'You must accept the terms and conditions to proceed';

  @override
  String get tratamientosDatosPersonalesAlert =>
      'You must accept the treatment of personal data to proceed';

  @override
  String get registrationSuccessful => 'Registration Successful';

  @override
  String get registrationSuccessfulDescription =>
      'Enter your username and password';

  @override
  String get locationDenied =>
      'Appimoption+ needs to access your current location to work correctly.';

  @override
  String get gpsDisabled =>
      'Gps is disabled. \nAppimoption+ needs to access your current location to work correctly.';

  @override
  String get openSettings => 'Open settings';

  @override
  String get newTrip => 'New Trip';

  @override
  String get remote_work_title_text => 'Remote work';

  @override
  String get remote_work_watch_telecommuting_text => 'Watch my telecommuting';

  @override
  String get remote_work_working_remotely_today_text =>
      'Working remotely today';

  @override
  String get remote_work_report_full_time_text => 'Full time';

  @override
  String get mytelecommuniting => 'My telecommuting';

  @override
  String get points_view_error_load_campaigns_text =>
      'We are in a new accumulation period; register your trips in Appimotion+ and view your points here';

  @override
  String get points_view_campaign_title_text => 'Current campaigns';

  @override
  String get points_view_soon_campaign_title_text => 'Upcoming campaigns';

  @override
  String custom_card_campaign_points_dates_text(
      Object dateEnd, Object dateStart) {
    return '$dateStart - $dateEnd';
  }

  @override
  String get custom_card_campaign_points_redeem_text =>
      'You can redeem them until';

  @override
  String get custom_card_campaign_available_points_text => 'Available points';

  @override
  String get custom_card_campaign_points_redeemed_text => 'Redeemed';

  @override
  String get custom_card_campaign_points_accumulated_text => 'Accumulated';

  @override
  String get custom_card_campaign_points_campaign_ended_text =>
      'Campaign ended';

  @override
  String get campaign_details_view_button_redeem_text => 'Redeem';

  @override
  String get award_controller_dialog_view_title_text =>
      'You have successfully redeemed your points!';

  @override
  String get custom_list_tile_redeem_points_appbar_text => 'Campaigns';

  @override
  String get custom_list_tile_redeem_points_title_text =>
      'Prizes you can redeem!';

  @override
  String get custom_list_tile_redeem_points_dialog_text =>
      'Are you sure to redeem your points for this award?';

  @override
  String get custom_dialog_start_route_error_validation_text =>
      'All fields are required';

  @override
  String get trip_transport_menu_no_route_title_text =>
      'There is no marked road for this type of vehicle in your city. But we can show you another alternative.';

  @override
  String get trip_transport_menu_show_map_text => 'Show map';

  @override
  String get trip_transport_menu_show_trip_information_text =>
      'Show trip information';

  @override
  String get startingPoint => 'Starting point';

  @override
  String get destination => 'Destination';

  @override
  String get businessRoute => 'I\'m on a business route';

  @override
  String get youarealready => 'You are already on the route';

  @override
  String get route => 'Route';

  @override
  String get back => 'Back';

  @override
  String get updatedvehicle => 'Updated vehicle';

  @override
  String get cancelreservation => 'Cancel reservation';

  @override
  String get vehiclemodification => 'Vehicle modification';

  @override
  String get retry => 'Retry';

  @override
  String get meetingpoint => 'Meeting point';

  @override
  String get detailsforyourreservation => 'My reservation details';

  @override
  String get time => 'Time';

  @override
  String get textchat => 'Text chat';

  @override
  String get youareinvehicle => 'You are in the vehicle of';

  @override
  String get useravailable => 'No hay usuarios disponibles';

  @override
  String get notyetstarted => 'The driver has not yet started the trip.';

  @override
  String get sendmessage => 'Send a message';

  @override
  String get yearsold => 'You must be at least 16 years old.';

  @override
  String get arrive => 'Arrive';

  @override
  String get errorEndingTrip => 'Error when ending the trip';

  @override
  String get messageErrorEndingTrip =>
      'The trip could not be completed. Please try again.';

  @override
  String get withDriver => 'I am with the driver';

  @override
  String get endTrip => 'End Trip';

  @override
  String get whereDoUWantGo => 'Where do you want to go?';

  @override
  String get endTripCongrats => 'You Finish Your Trip!';

  @override
  String get points => 'Points';

  @override
  String get processingofdata => 'Processing of personal data';

  @override
  String get developby => 'Developed by';

  @override
  String get tripDetails => 'Trip Details';

  @override
  String get publishButton => 'Publish';

  @override
  String get emissionsGenerated => 'Emissions Generated';

  @override
  String get start => 'Start';

  @override
  String get startInYourLocation => 'Start In Your Location';

  @override
  String get endInLocation => 'End In Location';

  @override
  String get pleaseResentCode =>
      'We noticed that you did not finish the registration, please request a new code';

  @override
  String get loadingData => 'Loading Data';

  @override
  String get pleaseWait => 'Please Wait';

  @override
  String get somethingWentWrong => 'Something went wrong, try again';

  @override
  String get youcannotendyouride =>
      'You cannot end your ride because the driver has already done so.';

  @override
  String get rememberselectdriver =>
      'Remember to select the \'I\'m with the driver\' option on your next carpooling trip.';

  @override
  String get ok => 'Ok';

  @override
  String get version => 'Version';

  @override
  String get myvehicles => 'My Vehicles';

  @override
  String get choosethevehicleyouwillusetoday =>
      'Choose the vehicle you will use today';

  @override
  String get availableslots => 'Available slots';

  @override
  String get departuretime => 'Departure time';

  @override
  String get slots => 'slots';

  @override
  String get addsanothervehicle => 'Adds another vehicle';

  @override
  String get vehiclemodel => 'Vehicle model';

  @override
  String get vehiclecolor => 'Vehicle color';

  @override
  String get licenseplate => 'License plate';

  @override
  String get vehicletype => 'Vehicle type';

  @override
  String get registervehicle => 'Register Vehicle';

  @override
  String get emptyTextFieldPlate => 'Please enter your plate';

  @override
  String get emptyTextFieldSlots => 'Please enter the available slots';

  @override
  String get emptyPickerColor => 'Please select vehicle color';

  @override
  String get errorAlertRegisterVehicle =>
      'The availability of your vehicle must be numeric.';

  @override
  String get errorInPlate =>
      'The plate format is incorrect. It should be three letters followed by three numbers.';

  @override
  String get errorInSeats =>
      'The number of available slots must be between 1 and 4.';

  @override
  String get emptyTextFieldModel => 'Please enter a model';

  @override
  String get selectAnHour => 'Select a time';

  @override
  String get errorInSelectAnHour =>
      'Please do not forget to select the availability number.';

  @override
  String get update_vehicle_title_text => 'Upgrade your vehicle';

  @override
  String get requests => 'Requests';

  @override
  String get accepted => 'Accepted';

  @override
  String get rejected => 'Rejected';

  @override
  String get accept => 'Accept';

  @override
  String get reject => 'Reject';

  @override
  String get duration => 'Duration';

  @override
  String get fuel => 'Fuel';

  @override
  String get carpooling => 'Carpooling';

  @override
  String get requestCarpoolingTitle => 'Your request has been\n';

  @override
  String get requestCarpoolingBody => 'sent to';

  @override
  String get distance => 'Distance';

  @override
  String get today => 'Today';

  @override
  String get hours => 'Hours';

  @override
  String get youreportedremotework => 'You reported remote work';

  @override
  String get hoursofrest => 'Also include breaks';

  @override
  String get indicatorsforremotework => 'Indicators for remote work';

  @override
  String get begin => 'Begin';

  @override
  String get finish => 'Finish';

  @override
  String get finishedyourremotework => 'Finished your remote work';

  @override
  String get detailsforyourremotework => 'Details for your remote work';

  @override
  String get activetelework => 'There is already a trip at that time.';

  @override
  String get totalhourscannot => 'The total hours cannot be 0.';

  @override
  String get remove => 'Remove';

  @override
  String get cancel => 'Cancel';

  @override
  String get areyousureyouwanttodeletethetrip =>
      'Are you sure you want to delete the teleworking?';

  @override
  String get tripcancelledsuccessfully => 'Trip cancelled successfully';

  @override
  String get badRequest => 'Bad Request';

  @override
  String get fotfound => 'Not Found';

  @override
  String get servererror => 'Server Error';

  @override
  String get termConditionsMessage =>
      'Appimotion Plus needs your location for registration, access, and subsequent use for the purpose and goal of materializing the function of the mobile application, which is to manage employee trips in such a way that sustainable mobility strategies can be generated. Background location information will only be activated when starting a trip, regardless of the mode of transportation.';

  @override
  String get termConditionsMessageTitle => 'Using your location within the APP';

  @override
  String get yes => 'Yes';

  @override
  String get travelhistory => 'Travel history';

  @override
  String get noTravelHistory => 'there is no travel history';

  @override
  String get accumulated => 'accumulated';

  @override
  String get finished => 'Finished';

  @override
  String get active => 'Active';

  @override
  String get startdate => 'Start date';

  @override
  String get enddate => 'End date';

  @override
  String get startatyourlocation => 'Start at your location';

  @override
  String get settings => 'Settings';

  @override
  String get accountprivacy => 'Account and Privacy';

  @override
  String get activity => 'Activity';

  @override
  String get recentlocations => 'Recent Locations';

  @override
  String get checklocations => 'Check your recent locations.';

  @override
  String get accountinformation => 'Account Information';

  @override
  String get termsofuse => 'Terms of Use';

  @override
  String get privacypolicy => 'Privacy Policy';

  @override
  String get understandwhat =>
      'Understand what data is collected and used in Appimotion+. Read our terms of use and privacy policy.';

  @override
  String get deleteaccount => 'Delete account';

  @override
  String get ifyoudelete =>
      'If you delete your account, all your stored data will be erased, and the record cannot be undone permanently.';

  @override
  String get wouldyoulike =>
      'Would you like to delete your Appimotion+ account?';

  @override
  String get thisaction => 'This action cannot be undone';

  @override
  String get companybus => 'Company bus';

  @override
  String get languageoftheapp => 'Application language';

  @override
  String get confirmation => 'Confirmation';

  @override
  String get areyousure =>
      'Are you sure you want to delete your account? This action can not be undone.';

  @override
  String get delete => 'Delete';

  @override
  String get profile => 'Profile';

  @override
  String get editprofile => 'Edit profile';

  @override
  String get myreservations => 'My reservations';

  @override
  String get expiredtoken =>
      'For security reasons, your session has expired. Please log in again to continue.';

  @override
  String get reserve => 'Reserve';

  @override
  String get errorInReserve => 'Could not be booked';

  @override
  String get myrequests => 'My requests';

  @override
  String get frequentlyaskedquestions => 'Frequently Asked Questions';

  @override
  String get logout => 'Log out';

  @override
  String get ambassadorssubtitle =>
      'We are in the process of changing our points accumulation campaign. You will soon be able to see the ambassadors.';

  @override
  String get ambassadors => 'Ambassadors';

  @override
  String get therearenoreservationsavailable =>
      'There are no reservations available';

  @override
  String get notice => 'Notice';

  @override
  String get youcannotcompletetelecommuting =>
      'Still, you cannot complete telecommuting.';

  @override
  String get notifications => 'Notifications';

  @override
  String get atthemomentyoudonthaveanypendingtrips =>
      'At the moment you don\'t have any pending trips';

  @override
  String get atpendingrequests => 'At the moment, you have no pending requests';

  @override
  String get finance => 'Finance';

  @override
  String get supplies => 'Supplies';

  @override
  String get male => 'Male';

  @override
  String get female => 'Female';

  @override
  String get others => 'Others';

  @override
  String get nonbinary => 'Nonbinary';

  @override
  String get agender => 'Agender';

  @override
  String get save => 'Save';

  @override
  String get mypoints => 'My points';

  @override
  String get accumulatedpoints => 'Accumulated points';

  @override
  String get myfavoritedestinations => 'My favorite destinations';

  @override
  String get favoriteplacesnotfound => 'Favorite places not found';

  @override
  String get destinationadded => 'Destination added successfully';

  @override
  String get dialogs_favorite_trip_dialog_text => 'Location name';

  @override
  String get dialogs_favorite_trip_dialog_hint => 'My house';

  @override
  String get technicalsupport => 'Technical support';

  @override
  String get support_home_view_any_problem_text =>
      'Do you have any problem to report?';

  @override
  String get electronicmail => 'Email';

  @override
  String get termsandconditions => 'Terms and Conditions';

  @override
  String get dearuser => 'Dear User';

  @override
  String get termsandconditions1 =>
      'THE USER IS ADVISED TO CAREFULLY READ THE FOLLOWING TERMS AND CONDITIONS OF USE. BY ACCESSING APPIMOTION, IT WILL BE UNDERSTOOD THAT THE USER IS ACCEPTING THE FOLLOWING TERMS AND CONDITIONS. ';

  @override
  String get termsandconditions2 =>
      'BY ACCESSING AND USING THE SERVICES, YOU AGREE TO BE LEGALLY BOUND BY THESE TERMS AND CONDITIONS. IF YOU DO NOT ACCEPT THESE TERMS AND CONDITIONS, YOU MAY NOT ACCESS OR USE THE SERVICES.';

  @override
  String get termsandconditions3 =>
      'The 2.0 version of APPIMOTION is a technological development by SISTEMAS INTELIGENTES EN RED S.A.S. (hereinafter referred to as \'APPIMOTION\' or the \'Application\').';

  @override
  String get termsandconditions4 =>
      'APPIMOTION is a business information system (Mobile Application) that encourages the use of sustainable transportation modes by employees/associates/users (hereinafter \'User\' or Users\') of the organization to which they belong (hereinafter the \'Organization\'), contributing to the improvement of its sustainability indicators (Carbon Footprint, Equity Footprint, Quality of Life Footprint, and Energy Footprint) and therefore, it allows the Organization, likewise, to have easy access to information about its mobility and its contribution to sustainability through a Digital Platform.';

  @override
  String get termsandconditions5 =>
      'Therefore, APPIMOTION does not offer transportation services under any circumstances and is not responsible for damages or harm caused to third parties through the use of a particular mode of mobility. In this sense, the user acknowledges and accepts that Appimotion is solely an application through which they can manage the execution of efficient and sustainable journeys from a certain place of origin to their destination, using tools such as, for example, carpooling that the application itself allows to coordinate. Consequently, the use of such application will allow the user to manage their trips, but at no time shall SISTEMAS INTELIGENTES EN RED S.A.S. as the owner of the application or any of the companies of the ISA Group, be responsible for any accident, damage, or incident occurring during the adopted journey, and in that sense, the user accepts that said application is a means to manage their routes but does not constitute or form part of the means of transportation as such. Therefore, each user assumes their responsibility for the use of the platform, and any incident occurring with the means of transportation must be claimed before the transportation means or the corresponding third party where applicable. For this reason, we invite the user to act responsibly and to comply with the respective regulations regarding the mode of mobility used, understanding that it is their decision and responsibility to travel or not in a certain mode of mobility. Additionally, the generation of reports resulting from the Application may only be used by the Organization to which the user belongs, in accordance with its policies and procedures, and does not oblige APPIMOTION regarding the delivery of prizes or incentives associated with the use of the application.';

  @override
  String get termsandconditions6 =>
      'These Terms and Conditions may be modified at any time by APPIMOTION, reserving the right to update, modify, or delete the information contained in the Application. However, SISTEMAS INTELIGENTES EN RED S.A.S. as the owner of the application, will comply with the protection of the personal data of the users, as data subjects, in compliance with the provisions of Law 1581 of 2012 and the regulations that modify, complement, or add to it.';

  @override
  String get termsandconditions7 =>
      'For the purposes of the above, the user may request the updating or modification of their data, in accordance with the personal data processing policy provided on the website https://sistemasinteligentesenred.com.co/, which the user declares to know and accept when using the application.';

  @override
  String get termsandconditions8 =>
      'The user\'s data will be used for the purposes derived from the use of the application, which allow them to be identified as a user of it, their origin and destination routes, and in general, for commercial, advertising, statistical, and other purposes necessary for the use of Appimotion. Thus, by accessing Appimotion and accepting these terms and conditions, the user also authorizes the processing of their personal data, in accordance with the aforementioned.';

  @override
  String get termsandconditions9 =>
      'These Terms and Conditions govern the access or use that you, as an individual, may make, from any city in Colombia, of services made available by APPIMOTION, as defined below.';

  @override
  String get services_header => '1. SERVICES';

  @override
  String get services1 =>
      'APPIMOTION allows users to select from different modes of transportation according to their destination, find the real-time location of the route of the Organization to which they belong – if provided by said Organization -consult sustainability indicators for each mode of transportation on the route to be taken and accumulated indicators on their profile, calculate points earned and incentives according to the program defined by the Organization to which they belong – in case the Organization has designed the respective plan - share routes of their own vehicle and request it, among others. (hereinafter the \'Services\'). For more detail, other functionalities can be consulted in the User Manual.';

  @override
  String get services2 =>
      'TO ENABLE ALL FUNCTIONALITIES, THE USER MUST BE REGISTERED WITH A CORPORATE EMAIL FROM THE ORGANIZATION THAT HAS CONTRACTED THE SERVICES OF APPIMOTION. THEREFORE, AS LONG AS THE SERVICES ARE NOT CONTRACTED, THE USER WILL NOT HAVE ACCESS TO THE FUNCTIONALITIES OF THE APPLICATION. APPIMOTION RESERVES THE RIGHT TO RESTRICT/MODIFY THESE FUNCTIONALITIES.';

  @override
  String get services3 =>
      'Subject to compliance with these Terms and Conditions, APPIMOTION grants a limited, non-exclusive, non-sublicensable, revocable, non-transferable license to the Application for: (i) access and use of APPIMOTION on your personal device(s) only in connection with your use of the Services; and (ii) access and use of any content, information, and related material that may be made available through the Services, in each case only for your personal, non-commercial use.';

  @override
  String get services4 =>
      'APPIMOTION reserves any rights not expressly granted in these Terms and Conditions.';

  @override
  String get services5 =>
      'You may not: (i) remove any copyright, trademark, or other proprietary notices from any part of the Services; (ii) reproduce, modify, prepare derivative works based upon the Services, distribute, license, lease, sell, resell, transfer, publicly display, publicly perform, transmit, stream; (iii) decompile, reverse engineer, or disassemble the Services, except as permitted by applicable law; (iv) link, mirror, or frame any part of the Services; (v) cause or launch any programs or scripts for the purpose of scraping, indexing, surveying, or otherwise data mining any portion of the Services or unduly burdening or hindering the operation and/or functionality of any aspect of the Services; or (vi) attempt to gain unauthorized access to or damage any aspect of the Services or its related systems or networks.';

  @override
  String get services6 =>
      'None of these Terms and Conditions nor your use of the Services transfer or grant you any rights: (i) in or to the Services, except for the limited license granted above on a temporary basis; or (ii) to use or reference in any manner APPIMOTION’s company names, logos, product and service names, trademarks, or service marks or those of its licensors, for commercial purposes.';

  @override
  String get services7 =>
      'Considering that the Services are provided in connection with the business information system of the Organization to which you belong, said Organization may establish other terms of use of the Application, which are equally binding on users, for this reason, APPIMOTION may cancel a user\'s subscription upon request of the Organization to which they belong, without notification or compensation to the user. However, the specific conditions related to the use of the application provided here must be respected by the Organization and by each user. Additionally, once the user\'s relationship with the Organization to which they belong ends, their license will be terminated and any copy of information or content related to Appimotion will be requested from the USER through said Organization.';

  @override
  String get access => '2. ACCESS';

  @override
  String get user_account1 =>
      'The user is solely authorized to use their account and, therefore, is responsible for maintaining the confidentiality of any password. If the user becomes aware of any unauthorized access to their account, attempted use of their password, or suspects any security breach, please contact us immediately.';

  @override
  String get user_account2 =>
      'APPIMOTION is not responsible for any loss arising from the unauthorized use of the user\'s account.';

  @override
  String get user_account3 =>
      'The user shall not create or use, under their own identity or under the identity of a third party, any account other than the one initially created.';

  @override
  String get user_account4 =>
      'For transparency, improvement of information accuracy, or prevention or detection of fraud, APPIMOTION may establish mechanisms to verify the information provided in the user\'s profile or any type of entered information.';

  @override
  String get user_account5 =>
      'Therefore, for the use of certain Services, conditions may be established or certain behaviors may be required of Users, for example, but not limited to, the use of QR codes, the parameterization of speeds and acceleration with reasonable standards.';

  @override
  String get user_account6 =>
      'The detection of inappropriate use of the Application or manipulation of established controls may result in the cancellation of the account, or loss of points or prizes, or the consequences established by the Organization to which the user belongs, as well as the contractual and legal consequences established for the inappropriate use of information and manipulation of the tool.';

  @override
  String get rights_and_protection1 => '3. COPYRIGHT AND TRADEMARK PROTECTION';

  @override
  String get rights_and_protection2 =>
      'APPIMOTION makes available to the User a series of information accessible through the Application.';

  @override
  String get rights_and_protection3 =>
      'These materials and documents are regulated by this policy and by applicable regulations, which consist partly of the reproduction of the information provided by the user and partly of information processed, elaborated, and developed by APPIMOTION. Regarding this latter part, there are copyright rights in favor of APPIMOTION.';

  @override
  String get rights_and_protection4 =>
      'All information, texts, graphics, presentation and design of the APPIMOTION application, as well as the software, source codes, and in general the computer program that constitutes and supports APPIMOTION, are protected by Copyright according to national legislation and international standards and may not be used by the user or the Organization to which they belong, without the corresponding authorizations; otherwise, SISTEMAS INTELIGENTES EN RED S.A.S., will be empowered to take the corresponding legal actions to ensure respect for and effective use of those rights and the compensations and damages that may arise.';

  @override
  String get rights_and_protection5 =>
      'All distinctive signs of APPIMOTION (trademarks, logos, buttons, color combinations, presentation of content and its structure, buttons or banners) enjoy trademark protection. Therefore, none of the aforementioned elements may be reproduced, communicated, distributed, copied, used, transmitted, sold, or commercialized in any way without the prior written authorization of APPIMOTION or SISTEMAS INTELIGENTES EN RED S.A.S.';

  @override
  String get rights_and_protection6 =>
      'In no case should it be understood that APPIMOTION grants or guarantees licenses for the use of its distinctive signs or copyrights.';

  @override
  String get rights_and_protection7 =>
      'APPIMOTION, through the APPIMOTION application, offers the most updated version of information, according to the different sources that generate it. For this reason, APPIMOTION suggests using the contents of APPIMOTION as a general reference.';

  @override
  String get system_connection_header =>
      '4. OPERATION AND EFFECTIVENESS \nOF THE CONNECTION SYSTEM';

  @override
  String get system_connection1 =>
      'APPIMOTION reserves the right to make changes and modifications of any kind and is not responsible for delays, failures, errors, suspensions, or inconveniences in the communication or connection system for the time it takes for the corresponding update, modification, or change to take effect.';

  @override
  String get system_connection2 =>
      'Additionally, the user is responsible for obtaining access to the necessary data network to use the Services and for the costs associated with the use of such data network. In this sense, the user will bear the costs, fees, and charges for access and use of the data network to use the application. Therefore, the user is responsible for acquiring and updating compatible hardware or devices necessary to access and use the Services and Applications and any updates thereof.';

  @override
  String get system_connection3 =>
      'APPIMOTION does not guarantee that the Services, or any part thereof, will function on any particular hardware or device. Additionally, the Services may be subject to dysfunctions or delays inherent to the use of the Internet and electronic communications available to or accessible by the user.';

  @override
  String get exclusion_of_liability_header => '5. LIABILITY EXCLUSION';

  @override
  String get exclusion_of_liability1 =>
      'APPIMOTION makes its best efforts to implement computer security measures, however, it is not responsible contractually or extracontractually for the consequences that the use of APPIMOTION may entail for the User, including, but not limited to, actions of viruses, worms, Trojan horses, hackers, spyware, or damage to their equipment, alterations to the computer system, electronic documents, or user files.';

  @override
  String get exclusion_of_liability2 =>
      'APPIMOTION and/or SISTEMAS INTELIGENTES EN RED S.A.S. SHALL NOT BE LIABLE FOR INDIRECT DAMAGES, INCLUDING LOST PROFITS, DATA LOSS, PERSONAL INJURY, OR PROPERTY DAMAGE, NOR FOR RELATED DAMAGES, OR IN CONNECTION WITH, OR OTHERWISE ARISING FROM ANY USE OF THE SERVICES.';

  @override
  String get exclusion_of_liability3 =>
      'Additionally, the user agrees to indemnify and hold harmless APPIMOTION and/or SISTEMAS INTELIGENTES EN RED S.A.S. and its administrators, directors, employees, and contractors for any claim, demand, loss, liability, and expense (including attorney\'s fees) arising from: (i) The user\'s use of the services or goods obtained through Appimotion; (ii) The breach or violation of any of these Terms and Conditions; (iii) The use of the information included by the user in their User Content when accessing or using Appimotion.';

  @override
  String get commitments_and_obligations_header =>
      '6. USER COMMITMENTS \nAND OBLIGATIONS';

  @override
  String get commitments_and_obligations1 =>
      'It is the user\'s commitment and responsibility to follow step by step and accurately the instructions, procedures, and requirements communicated by APPIMOTION. If not followed faithfully and accurately, APPIMOTION will not be responsible for the agility, result, response, development, or effects of the services and instructions communicated or provided through APPIMOTION.';

  @override
  String get commitments_and_obligations2 =>
      'The User must at all times respect the law, morals, and good customs while using the APPIMOTION application, and therefore this Application and its content may not be used in any way for illicit purposes, contrary to the legitimate interest of APPIMOTION, good faith, contrary to morals, or that in any way may limit, infringe or violate the rights of third parties. Nor may the user perform acts or actions that affect the functionality of APPIMOTION, overload it, deteriorate, damage, or in any way prevent its normal operation.';

  @override
  String get commitments_and_obligations3 =>
      'The User may only access the contents of the APPIMOTION application as indicated and in accordance with the instructions of APPIMOTION. The user must always respect intellectual property rights (copyright and industrial property rights) by using the information only for informational purposes and, under no circumstances, may the user use the content of the page for profit-making purposes or seek to reproduce the information.';

  @override
  String get shared_vehicle_header => '7. SHARED VEHICLE';

  @override
  String get shared_vehicle1 =>
      'APPIMOTION allows the user, as a driver, to add or remove routes with their respective stations and, as a passenger, to request a seat, among other functionalities.';

  @override
  String get shared_vehicle2 =>
      'Users of this functionality understand that the driver and the passenger or third parties are solely responsible for any damage to property or persons that may occur or be part of the use of the transportation services employed by them, and that these are not the responsibility of APPIMOTION-SISTEMAS INTELIGENTES EN RED S.A.S. or the Organization to which the user belongs. Therefore, all users of this service are encouraged to be responsible for conducting technical-mechanical inspections, as necessary for vehicle maintenance, and to have valid insurance.';

  @override
  String get shared_vehicle3 =>
      'Nor of the organization to which the user belongs. Therefore, all users of this service are invited to be responsible for carrying out the necessary technical-mechanical reviews for vehicle maintenance and to keep their respective insurance policies up to date.';

  @override
  String get shared_vehicle4 =>
      'The user, as a driver, has the obligation to publish trips in which there is a real intention to travel, and the user, as a passenger, has the corresponding obligation to request a seat in which there is also a real intention to travel.';

  @override
  String get shared_vehicle5 =>
      'To be a user in any of the conditions detailed here, users must belong to the organization to which the Application is registered.';

  @override
  String get safety_tips =>
      'Next, it is suggested to follow the following safe behaviors';

  @override
  String get safety_tips1 =>
      '• Do not make seat requests for trips with inaccurate information.';

  @override
  String get safety_tips2 =>
      '• Do not travel while under the influence of alcohol.';

  @override
  String get safety_tips3 => '• Respect traffic rules and speed limits.';

  @override
  String get safety_tips4 => '• Do not travel in an overcrowded vehicle.';

  @override
  String get safety_tips5 =>
      '• Report unsafe behaviors to authorities immediately.';

  @override
  String get safety_tips6 =>
      '• Avoid transporting hazardous, flammable, and/or illegal substances.';

  @override
  String get safety_tips7 => '• Keep a first aid kit handy.';

  @override
  String get safety_tips8 =>
      '• Keep contact information for a family member or friend for emergency cases.';

  @override
  String get safety_tips9 => '• Have a list of emergency hotline numbers.';

  @override
  String get cancellation_policy1 =>
      'APPIMOTION, at the request of the Organization to which the user belongs, may cancel the Services of users, at its discretion or at any time, for non-compliance with the terms and conditions detailed here.';

  @override
  String get cancellation_policy2 =>
      'Likewise, APPIMOTION reserves the right to suspend or cancel the user\'s account if it is found to be used by the user for commercial, professional, profit-making purposes, inappropriately, or contrary to what is established in these terms and conditions, or when it is used outside of the Organization to which it belongs.';

  @override
  String get relationship =>
      '8. THE RELATIONSHIP BETWEEN APPIMOTION\n AND THE USER';

  @override
  String get relationship_with_APPIMOTION =>
      'For all legal purposes, the relationship between the User and APPIMOTION will be governed by these Terms and Conditions, by those communicated in a timely manner through APPIMOTION to the user or by any means, and by the Colombian regulations that are applicable.';

  @override
  String get jurisdiction_clause =>
      'APPIMOTION and the user expressly submit to the jurisdiction and competent Courts of the city of Medellín, Colombia.';

  @override
  String get international_service_clause =>
      'In the event that the service is provided outside the Colombian territory, the applicable regulations and competent jurisdiction will be agreed upon in each case between the Parties, which will be defined in the contract signed between them.';

  @override
  String get accuracy_of_information_clause =>
      'In no case does APPIMOTION respond for inaccuracies in the information provided by the user, not even regarding the verification of the correspondence of the user with the identity and data declared.';

  @override
  String get right_to_suspend_clause =>
      'APPIMOTION reserves the right to remove, suspend, limit, or prevent access to APPIMOTION when technical difficulties arise, or due to events that, in its opinion, diminish, affect, or nullify the security levels adopted for the proper functioning of said application.';

  @override
  String get notification => '9. NOTIFICATIONS';

  @override
  String get notification_content =>
      'APPIMOTION may notify the user of any updates, through a general notification in the Services or by sending an email to the email address registered in the user\'s account. The user can contact APPIMOTION via the following email: info@appimotion.com';

  @override
  String get tratamien =>
      '10. TREATMENT OF PERSONAL DATA\n AND INFORMATION - APPIMOTION';

  @override
  String get tratamien1 =>
      'APPIMOTION is a technological development whose current owner is SISTEMAS INTELIGENTES EN RED S.A.S. (hereinafter referred to as \'APPIMOTION\' or the \'Application\').';

  @override
  String get tratamien2 =>
      'For the purpose of compliance with Personal Data Protection legislation and ensuring the correct use and treatment of personal data, pursuant to Law 1581 of 2012 and the regulations that modify, complement, or add to it, SISTEMAS INTELIGENTES EN RED S.A.S. is the Controller and Processor of the Personal Data of which the user is the owner. Accordingly, the user acknowledges and accepts that, by accessing the services of Appimotion, they authorize the processing of their personal data for statistical, informational, advertising purposes, and in general, those required for the proper use of the service. Likewise, the user declares that they are aware of and accept the Personal Data Treatment Policy of SISTEMAS INTELIGENTES EN RED S.A.S., with which they express their agreement, as well as with these terms and conditions. In said policy, the user can learn about the channels enabled for the handling of their inquiries or claims arising from the processing of their personal data, as well as the purposes of such processing, their protection, and the rights granted to them as the information owner.';

  @override
  String get tratamien3 =>
      'For customers of the service located outside the Colombian territory, the aforementioned regulations will be applied to comply with national legislation regarding the processing of personal data of customers of SISTEMAS INTELIGENTES EN RED S.A.S. However, the PARTIES will also define the specific conditions applicable to the CLIENT\'s legislation, which will be established in the contract signed between them. \nYour privacy is important, so please take a moment to review these terms and conditions.';

  @override
  String get additional => '11. PERSONAL DATA - SPECIFIC ASPECTS.';

  @override
  String get additional_content1 =>
      'To access APPIMOTION and use the Services, the user must voluntarily and freely provide their accurate, sensitive (in exceptional cases), and/or non-sensitive personal identification data, such as: names, surnames, identification, age, gender, telephone, physical and electronic address, country, city, and other data that may be used in the account registration process.';

  @override
  String get additional_content2 =>
      'Thus, APPIMOTION may obtain the following data, which may vary depending on the specific needs for data collection, technological facilities, the nature of the services to be provided, among others; information that may be stored and/or processed on servers located in data centers, whether owned or contracted with third parties, located in different countries, provided that compliance with the guidelines for data transmission and transfer is ensured under legally established parameters.';

  @override
  String get text1 =>
      'In accordance with the above, the data mainly requested by the Data Controller and/or Processor mentioned above may include the following, among others:';

  @override
  String get text2 => '• General Identification Data of the user.';

  @override
  String get text3 => '• Location Data.';

  @override
  String get text4 => '• Socioeconomic Content Data.';

  @override
  String get text5 =>
      '• Sensitive Data: biometric data, including images, photographs, videos, voices and/or sounds, fingerprints, among others.';

  @override
  String get text6 =>
      '• Other data: Users\' IP addresses through cookies, information on transactions and activities related to the services.';

  @override
  String get text7 =>
      '• Information and personal data collected through surveys or other market research methods.';

  @override
  String get text8 =>
      '• Information required to address requests or claims from users or third parties.';

  @override
  String get purpose => '12. PURPOSES FOR THE PROCESSING\n OF PERSONAL DATA.';

  @override
  String get purpose_content1 =>
      'Private information and/or personal data of the data subjects are intended to be processed for the fulfillment of the purpose for which the user provided the personal data.';

  @override
  String get purpose_content2 =>
      'However, we may automatically receive and record information in our server logs from the user\'s browser, including their IP address, their device\'s name, the type and version of their web browser, referral addresses, among others.';

  @override
  String get purpose_content3 =>
      'There may be circumstances in which we may need to disclose personal information of our data subjects, such as: Employing other companies to perform functions on our behalf, such as support and maintenance of the Application, providing service to the User, sending email and correspondence, processing transactions or Application functionalities, contracting servers located inside or outside the Country (Colombia), requirements from authority or other functions necessary for APPIMOTION. However, in such cases, we require these third parties to use the information properly and protect it, in accordance with the applicable regulations.';

  @override
  String get purpose_content4 =>
      'The obligations included in these practices regarding the care or handling that the Data Controller must give to personal information do not apply when the information is required by a public or administrative entity exercising its legal functions or by court order.';

  @override
  String get purpose_content5 =>
      'By using APPIMOTION, additionally, the user authorizes the Data Controller to process this data for the following purposes: complying with the Application Services; generating reports for the User\'s Organization regarding the Application Services; determining their usage habits of the Application, both its functionalities (for example, but not limited to: location, prize redemption, routes, among others) and the mobile platform and browser they use (for example, but not limited to: time of use of the Application, browser or mobile platform used, Services used, Application queries, device IP address, cookie information, among others); conducting market and/or statistical analysis and/or segmentation; sending messages or information with business, commercial, advertising, promotional content, newsletters, event invitations; offering products and/or services, opinions about them; exchanging data with third parties and/or suppliers; providing functions and services related to user preferences, location, and preferences; linking third parties to the activities carried out, such as sharing a news, event, or situation, commenting on it, emailing it to a third party, indicating that it is liked or interesting so that their contacts/friends can see it on the social networks in which the User is registered, in internal operations, including problem-solving, data analysis, research, development, and improvement of the Application; allowing auditors or third parties access to the information and personal data to carry out internal or external audit processes inherent to the commercial activity being carried out; and in general, sending information regarding APPIMOTION and/or with APPIMOTION. In particular, we will be contacting the user through the email registered in the application, so the latter accepts and consents to receive communications through this medium, including, but not limited to: message notifications; information about Services, current promotions and prizes, and new and existing features provided directly or indirectly through the application. If the user does not wish to receive any of these communications, they may unsubscribe from the subscription list, but in such case, they will not have complete information about the application.';

  @override
  String get purpose_content6 =>
      'Additionally, APPIMOTION uses georeferencing systems for the execution of some of the Services, as well as the collection of the IP address or mobile device terminal for the purpose of identifying and collecting information related to the use of the Application, so with the use of APPIMOTION, the user authorizes the processing of this data by the user, in accordance with the data processing policies of the Data Controller or georeferencing system providers.';

  @override
  String get purpose_content7 =>
      'Additionally, to preserve the integrity of our databases, we are required to retain user information for the time of existence of the society(ies) to which the patrimony is transferred as a result of a corporate reorganization, if carried out, and in any case, for as long as the applicant is a user of the service. However, the user may request the revocation of their personal data, provided that there is no legal or contractual obligation requiring them to remain in said database.';

  @override
  String get purpose_content8 =>
      'Finally, the User\'s Organization may provide us with data listed in their profile, so any rights over such data will be validated with said Organization.';

  @override
  String get purpose_content9 =>
      'APPIMOTION may, for the purpose of transparency, improving accuracy, or preventing or detecting fraud, establish mechanisms to verify the information provided in the user\'s profile or any type of information entered by them.';

  @override
  String get knowledge_update =>
      '13. KNOWLEDGE, UPDATING AND\n RECTIFICATION OF PERSONAL INFORMATION';

  @override
  String get knowledge_update_content1 =>
      'The data subject has rights provided for in the Constitution and in the law, especially the right to know, update, rectify, and delete their personal information, as well as the right to revoke the consent given for the processing of personal data, provided that there is no legal or contractual obligation requiring the user to remain in the databases of the Data Controller and Processor.';

  @override
  String get knowledge_update_content2 =>
      'For these purposes, the user may contact the channels provided by APPIMOTION, especially the email tratamientodedatos@sier.com.co';

  @override
  String get data_rights =>
      'INTELLIGENT SYSTEMS ON RED S.A.S. For these purposes, it is the person responsible and in charge of processing the personal data of Appimotion users. In particular, the User has the right to';

  @override
  String get data_rights_content1 =>
      '• Conocer, actualizar y rectificar sus datos personales frente a los Responsables del Tratamiento o Encargados del Tratamiento. Este derecho se podrá ejercer, entre otros frente a datos parciales, inexactos, incompletos, fraccionados, que induzcan a error, o aquellos cuyo tratamiento esté expresamente prohibido o no haya sido autorizado.';

  @override
  String get data_rights_content2 =>
      '• Solicitar prueba de la autorización otorgada al Responsable del Tratamiento, de conformidad con los lineamientos previstos en la ley. Para el caso de Appimotion, la autorización del usuario es otorgada con el acceso a la aplicación y la aceptación de los presentes términos y condiciones, lo cual acepta expresamente el usuario.';

  @override
  String get data_rights_content3 =>
      '• Ser informado por el Responsable del Tratamiento o el Encargado del Tratamiento, previa solicitud, respecto del uso que le ha dado a sus datos personales.';

  @override
  String get data_rights_content4 =>
      '• Presentar ante la Superintendencia de Industria y Comercio quejas por infracciones a lo dispuesto en la ley 1581 de 2012 y las demás normas que la modifiquen, adicionen o complementen, de acuerdo con el procedimiento establecido para el efecto.';

  @override
  String get data_rights_content5 =>
      '• Revocar la autorización y/o solicitar la supresión del dato cuando en el Tratamiento no se respeten los principios, derechos y garantías constitucionales y legales. La revocatoria y/o supresión procederá cuando no exista un deber legal o contractual de permanecer en las bases de datos del Responsable y Encargado de los datos o cuando la Superintendencia de Industria y Comercio haya determinado que, en el Tratamiento, el Responsable o Encargado han incurrido en conductas contrarias a la ley y a la Constitución;';

  @override
  String get data_rights_content6 =>
      '• Acceder en forma gratuita a sus datos personales que hayan sido objeto de Tratamiento, previa solicitud al Responsable, en los términos de la normatividad vigente que le sea aplicable.';

  @override
  String get withdrawal_process =>
      'The process of withdrawing a database will comply with the legal terms for this purpose, so the Services will be active until the respective request is perfected within the systems of the Controller and Data Processor.';

  @override
  String get authorization_validity =>
      'The owner of the personal data accepts and acknowledges that this authorization will be valid from the moment in which, as a user, he/she accepts the use of Appimotion and during the time in which SISTEMAS INTELIGENTES EN RED S.A.S. carries out the activities inherent to its corporate purpose and/or until the owner of the data requests the revocation of the authorization on them, as long as there is no legal or contractual duty to remain in said database. In any case, the user recognizes and accepts that it is necessary to have their personal data to allow compliance with legal and/or contractual obligations by SISTEMAS INTELIGENTES EN RED S.A.S., especially in accounting, fiscal and tax matters, throughout the time necessary to address the provisions applicable to the matter in question, the administrative, accounting, fiscal, legal and historical aspects of the information, as well as any event provided for by law.';

  @override
  String get privacy_policy_update =>
      'INTELLIGENT SYSTEMS ON RED S.A.S. may unilaterally change its privacy policy and use of personal data. For the purposes of the above, it will publish any modification to said policy on its website.';

  @override
  String get exercise => '14. EXERCISE OF RIGHTS';

  @override
  String get exercise_rights =>
      'Law 1581 of 2012 and the regulations modifying, complementing, or adding to it aim to provide every individual who is the holder of personal data with a set of guarantees for the protection of their personal information.';

  @override
  String get exercise_rights_detail =>
      'In this regard, for the exercise of the rights of the data subjects, those who may exercise them according to the parameters established in Law 1581 of 2012 and the regulations modifying, complementing, or adding to it are as follows: the data subjects, their heirs, their representative or attorney-in-fact, or persons acting on behalf of or for another.';

  @override
  String get exercise_rights_detail2 =>
      'When the request is made by a person other than the data subject and it is not accredited that the same acts on behalf of the latter, it will be considered as not submitted. Therefore, such requests must be accompanied by the corresponding support, which allows evidencing the authority granted by law or by the data subject to these third parties.';

  @override
  String get contact_information =>
      'For inquiries, complaints, claims, or to exercise the user\'s rights, you can contact us via email at: tratamientodedatos@sier.com.co; or call the following number: (57) 320 10 58 or submit your request at Carrera 64 C No. 72 - 58 Floor 3 Medellín, during business hours from Monday to Thursday from 7:30 a.m. to 5:00 p.m. and Fridays until 4:30 p.m.';

  @override
  String get veracity => '15. VERACITY OF INFORMATION';

  @override
  String get veracity_information =>
      'SISTEMAS INTELIGENTES EN RED S.A.S. assumes that the information obtained for the processing of the user\'s personal data has been provided voluntarily and is truthful, so this company will not be liable for the inaccuracy of the information provided by the user. When the user uses APPIMOTION, they agree to provide updated and complete information. In the event that the information is not true, truthful, or is outdated or incomplete in any aspect, SISTEMAS INTELIGENTES EN RED S.A.S., as the Controller and Processor of the data, may terminate the Services provided to the user.';

  @override
  String get veracity_information2 =>
      'Individuals under 18 years of age may not register as users of APPIMOTION. To comply with this condition, APPIMOTION may take the necessary and proportional measures to ensure this.';

  @override
  String get maintenance => '16. PLATFORM MAINTENANCE';

  @override
  String get maintenance_information =>
      'SISTEMAS INTELIGENTES EN RED S.A.S. may perform maintenance on the platform when required, to improve its use or to address failures or disruptions in its availability. In such events, the company will make its best effort to provide prompt and timely solutions to these issues, minimizing their impact on the user. However, these situations cannot be exploited by the user to demand compensation or any economic recognition, as they correspond solely to necessary maintenance or attention to issues presented in the application.';

  @override
  String get compliance_with_law =>
      'In compliance with Law 1581 of 2012 and the regulations modifying, complementing, or adding to it, SISTEMAS INTELIGENTES EN RED S.A.S. (hereinafter THE COMPANY) has implemented mechanisms to protect the information of the holders of the personal data that rest in its databases. For this purpose, when accessing the service provided by the COMPANY, users of this application declare that they are aware of the Personal Data Processing Policy of APPIMOTION, provided at: Data Protection Policy - Intelligent Network Systems (sier.com.co)';

  @override
  String get user_declaration =>
      'In accordance with the foregoing, the user declares that this application is a technological development of THE COMPANY and authorizes the latter, as DATA PROCESSOR AND CONTROLLER, to process their data, for the following purposes, set forth in its Terms and Conditions of Use:';

  @override
  String get user_declaration_detail =>
      '\"(...) comply with the Application Services; generate reports for the Organization to which the user or holder of the personal data belongs (if applicable), regarding the Application Services; determine the usage habits of the Application, both its functionalities and the mobile platform and browser used (for example, but not limited to: time spent using the Application, the browser or platform used, the Services utilized, Application queries, device IP address, cookie information, among others); conduct market and/or statistical analysis and/or segmentation; send messages or information with business, commercial, advertising, promotional content, newsletters, event invitations; offer products and/or services, opinions on these; exchange data with third parties and/or providers; provide functions and services related to user tastes, location, and preferences; link third parties to the activities carried out, such as sharing news, events, or situations, commenting on them, sending them by email to a third party, indicating that they are of interest or liking so that their contacts/friends can see them on the social networks in which the User is registered, in internal operations, including problem-solving, data analysis, research, development, and improvement of the Application; allow access to information and personal data to auditors or third parties to carry out internal or external audit processes inherent to the commercial activity being developed; and in general, send information related to APPIMOTION and/or with APPIMOTION (...)\" as well as to transmit or transfer data, when necessary, in compliance with Colombian legal parameters;';

  @override
  String get user_declaration_note =>
      'In addition, APPIMOTION uses georeferencing systems for the execution of some Services, as well as the collection of the IP address or mobile device terminal for the purpose of identifying and collecting information related to the use of the Application, so, with the use of APPIMOTION, the user authorizes the processing of this data by the user, in accordance with the data processing policies of the Controller or georeferencing system providers. Additionally, to preserve the integrity of our databases, it is required that we retain the user\'s information for the time of existence of the company(ies) or when applicable, to which the assets are transferred, on the occasion of a corporate reorganization, if carried out and in any case, for as long as the applicant is a user of the service. However, the user may request the revocation of their personal data, provided that there is no legal or contractual obligation that requires them to remain in said database.';

  @override
  String get user_rights =>
      'As the user of the application and the holder of the information, you have the right to know, update, and rectify your personal data and, only in cases where it is appropriate, in accordance with current legal guidelines, to delete them or revoke the authorization granted for their processing.';

  @override
  String get user_support =>
      'If you wish to make any inquiries or complaints related to the processing of your personal data, you can visit the website portal https://sier.com.co/contactenos/ or write to the email tratamientodedatos@sier.com.co. You can also call the hotline (57) 320 10 58 or submit your request to Carrera 64 C No. 72 – 58 Floor 3, Medellín, during business hours from Monday to Thursday from 7:30 a.m. to 5:00 p.m. and Fridays until 4:30 p.m.';

  @override
  String get searchandadddestination => 'Search and add destination';

  @override
  String get searchlocation => 'Search and add destination';

  @override
  String get recentdestinations => 'Recent destinations';

  @override
  String get searchresults => 'search results';

  @override
  String get search => 'search';

  @override
  String get dateFormat => 'en';

  @override
  String get theuserwassuccessfullyedited =>
      'The user was successfully edited.';

  @override
  String get successfuledition => 'Successful edition';

  @override
  String get tripdeleted => 'Trip deleted';

  @override
  String get servicionodisponible => 'Error: Service Unavailable';

  @override
  String get thereisalreadyanactivetelecommuting =>
      'There is already an active telecommuting.';

  @override
  String get close => 'Close';

  @override
  String get birthdatealert =>
      'The date of birth must be between 15 and 70 years ago.';

  @override
  String get birthdatealert2 => 'The date format must be DD/MM/YYYY.';

  @override
  String get indicatorsofmyjourney => 'Indicators of my journey';

  @override
  String get minutes => 'Minutes';

  @override
  String get toinvitepassengers => 'To invite passengers';

  @override
  String get nextpassenger => 'Next passenger';

  @override
  String get reservations_business_route_details_title_text =>
      'Company bus reserved';

  @override
  String get trip_carpooling_driver_list_title_text => 'Carpooling';

  @override
  String trip_carpooling_driver_list_subtitle_text(Object selectedDate) {
    return 'Routes available for $selectedDate find more routes by entering the filter.';
  }

  @override
  String get trip_carpooling_driver_body_name_text => 'No name';

  @override
  String get trip_carpooling_driver_body_available_slots_text =>
      'Available seats ';

  @override
  String get trip_carpooling_driver_body_departure_time_text =>
      'Departure time';

  @override
  String get trip_carpooling_driver_body_departure_date_text =>
      'Departure date';

  @override
  String get trip_carpooling_driver_body_origin_text => 'Origin';

  @override
  String get trip_carpooling_driver_body_destination_text => 'Destination';

  @override
  String get trip_carpooling_driver_list_filter_title_text => 'Filter';

  @override
  String get trip_carpooling_driver_list_filter_clear_text => 'Clear';

  @override
  String get trip_carpooling_driver_list_filter_date_text => 'Date';

  @override
  String get trip_carpooling_driver_list_filter_name_text => 'Driver\'s name';

  @override
  String get trip_carpooling_driver_list_filter_button_apply_text => 'Apply';

  @override
  String get zones_controller_dialog_error_title_text => 'Zone not available';

  @override
  String get zones_controller_dialog_error_description_text =>
      'We regret to inform you that Appimotion+ is currently not available in your area. Consequently, the Carpooling and Business Route modules will be inaccessible.';

  @override
  String get custom_card_bus_list_view_route_text => 'View route';

  @override
  String get custom_body_card_bus_list_slots_available_text =>
      'Slots available';

  @override
  String get custom_reservation_dialog_title_text => 'Company bus reserved!';

  @override
  String get custom_reservation_dialog_subtitle_text => 'Remember to leave at';

  @override
  String get custom_reservation_dialog_arrive_text => 'You will arrive at';

  @override
  String get whenstartingyourtrip =>
      'When starting your trip, you will share data such as your name and vehicle information. Do you wish to continue?';

  @override
  String get atpendingrequeststele =>
      'At the moment, you have no telecommuting tasks pending.';

  @override
  String get registerVehicle => 'Vehicle Registered';

  @override
  String get exception_favorite_headquarter_services =>
      'The location you are in does not currently have any branches.';
}
