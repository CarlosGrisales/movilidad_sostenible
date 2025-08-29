/// Archivo `endpoint.dart`.
///
/// Este archivo contiene las definiciones de las URLs de los endpoints utilizados en la aplicación.
/// Las URLs se generan dinámicamente utilizando variables globales y configuraciones cargadas desde
/// el archivo `.env`.

import 'package:appimotion_plus/utils/globals.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

/// URL base de la API.
String? home = dotenv.env['home'] ?? 'API_URL not found';

/// ### Endpoints de Identidad
/// - **`indentity`**: URL base para los servicios de identidad.
/// - **`loginEntraId`**: Endpoint para iniciar sesión con EntraID.
/// - **`getmobileapps`**: Endpoint para obtener las aplicaciones móviles.
String get indentity => '$home/identity/$deviceLanguage/api';
String get loginEntraId => '$indentity/entraid/appsmobile';
String get getmobileapps => '$indentity/authentication/getmobileappsclaims';

/// ### Endpoints de Empleados
/// - **`employees`**: URL base para los servicios de empleados.
/// - **`createUser`**: Endpoint para crear un usuario.
/// - **`deleteUser`**: Endpoint para eliminar un usuario.
/// - **`userCode`**: Endpoint para obtener el código de verificación.
/// - **`resendCode`**: Endpoint para reenviar el código de verificación.
/// - **`favoritePlace`**: Endpoint para gestionar lugares favoritos.
/// - **`userByEmail`**: Endpoint para obtener un usuario por correo.
/// - **`userByToken`**: Endpoint para obtener un usuario por token.
/// - **`userProfileMobile`**: Endpoint para obtener el perfil del usuario.
/// - **`userFirebaseToken`**: Endpoint para gestionar el token de Firebase.
/// - **`topincurrentcampaign`**: Endpoint para obtener el top de la campaña actual.
/// - **`getUserCampaigns`**: Endpoint para obtener las campañas del usuario.
/// - **`redeemAward`**: Endpoint para redimir premios.
/// - **`employeesPlusHome`**: Endpoint para gestionar vehículos (carpooling).
String get employees => '$home/employee/$deviceLanguage/api';
String get createUser => '$employees/user';
String get deleteUser => '$employees/user';
String get userCode => '$employees/userconfiguration/verificationtoken';
String get resendCode => '$employees/userconfiguration/resendverificationtoken';
String get favoritePlace => '$employees/favoriteplace';
String get userByEmail => '$employees/user/email';
String get userByToken => '$employees/user/claim';
String get userProfileMobile => '$employees/user/profile';
String get userFirebaseToken => '$employees/user/tokendevice';
String get topincurrentcampaign => '$employees/userscore/topincurrentcampaign';
String get getUserCampaigns => '$employees/userscore/campaigns';
String get redeemAward => "$employees/redemption";
String get employeesPlusHome => "$employees/vehicle";

/// ### Endpoints de SuperAdmin
/// - **`superAdmin`**: URL base para los servicios de SuperAdmin.
/// - **`telephonePrefix`**: Endpoint para obtener prefijos telefónicos.
/// - **`gender`**: Endpoint para obtener géneros.
/// - **`versionLatest`**: Endpoint para obtener la última versión.
/// - **`zones`**: Endpoint para obtener zonas por nombre.
String get superAdmin => '$home/superadmin/$deviceLanguage/api';
String get telephonePrefix => '$superAdmin/telephoneprefix';
String get gender => '$superAdmin/gender';
String get versionLatest => '$superAdmin/versioninfo/latest';
String get zones => '$superAdmin/zone/getbyname';

/// ### Endpoints de Gestión
/// - **`management`**: URL base para los servicios de gestión.
/// - **`headquarter`**: Endpoint para obtener sedes por cliente.
/// - **`headquarterZone`**: Endpoint para obtener zonas por sede.
/// - **`headquarterArea`**: Endpoint para obtener áreas por cliente.
/// - **`categoryCall`**: Endpoint para obtener categorías.
/// - **`categoryCallClaims`**: Endpoint para obtener categorías de reclamos.
/// - **`categorySuggested`**: Endpoint para obtener categorías sugeridas.
/// - **`module`**: Endpoint para obtener módulos.
/// - **`getPointsTeleworking`**: Endpoint para obtener puntos de teletrabajo.
/// - **`getFavoriteLocation`**: Endpoint para obtener ubicaciones favoritas.
String get management => '$home/management/$deviceLanguage/api';
String get headquarter => '$management/headquarter/headquarterbyclientid';
String get headquarterZone => '$management/headquarter/zonebyheadquarterid';
String get headquarterArea => '$management/headquarter/areabyclientid';
String get categoryCall => '$management/category';
String get categoryCallClaims => '$management/category/claims';
String get categorySuggested => '$management/category/suggested';
String get module => '$management/module';
String get getPointsTeleworking =>
    '$management/clientpointconfig/teleworkingpoints';
String get getFavoriteLocation => "$management/headquarter/favoritelocation";

/// ### Endpoints de Notificaciones
/// - **`notification`**: URL base para los servicios de notificaciones.
/// - **`notificationOfUser`**: Endpoint para obtener notificaciones de un usuario.
String get notification => '$home/notification/$deviceLanguage/api';
String get notificationOfUser => '$notification/notification/user';

/// ### Endpoints de Google Maps
/// - **`placesApi`**: URL base para la API de lugares.
/// - **`routesApi`**: URL base para la API de rutas.
/// - **`suggestion`**: URL para obtener sugerencias de lugares.
const placesApi = 'https://maps.googleapis.com/v1/place';
const routesApi = 'https://routes.googleapis.com/directions/v2:computeRoutes';
const suggestion = 'https://places.googleapis.com/v1/places:autocomplete';

/// ### Endpoints de Rutas
/// - **`trip`**: URL base para los servicios de rutas.
/// - **`tripEndpoint`**: Endpoint para gestionar viajes.
/// - **`routes`**: Endpoint para obtener información de rutas.
/// - **`lastesttrip`**: Endpoint para obtener el último viaje.
String get trip => '$home/route/$deviceLanguage/api';
String get tripEndpoint => '$trip/trip';
String get routes => '$trip/googlemaps/getrouteinformation';
String get lastesttrip => '$trip/trip/lastesttrip';

/// ### Endpoints de Carpooling
/// - **`getTripshared`**: Endpoint para obtener usuarios compartidos.
/// - **`getTripSharedUsersApplicant`**: Endpoint para obtener solicitantes.
/// - **`emissions`**: Endpoint para simulación de emisiones.
/// - **`tripHistory`**: Endpoint para historial de viajes.
/// - **`sharedUser`**: Endpoint para usuarios compartidos.
/// - **`sendRequest`**: Endpoint para enviar solicitudes.
/// - **`cancelRequest`**: Endpoint para cancelar solicitudes.
/// - **`acceptRequest`**: Endpoint para aceptar solicitudes.
/// - **`rejectRequest`**: Endpoint para rechazar solicitudes.
/// - **`getTripSharedApplicants`**: Endpoint para obtener solicitantes compartidos.
/// - **`canceltrip`**: Endpoint para cancelar viajes.
/// - **`getNotification`**: Endpoint para obtener notificaciones.
/// - **`getPendingCarpoolingTrips`**: Endpoint para viajes pendientes.
/// - **`startCarpoolingDriverTrip`**: Endpoint para iniciar viajes.
/// - **`cancelCarpoolingDriverTrip`**: Endpoint para cancelar viajes.
String get getTripshared => '$trip/tripsharedusers';
String get getTripSharedUsersApplicant =>
    '$trip/tripsharedusers/usersapplicants';
String get emissions => '$trip/trip/emissionssimulation';
String get tripHistory => '$trip/trip/travelhistory';
String get sharedUser => '$trip/trip/shareduser';
String get sendRequest => '$trip/tripsharedusers/sendrequest';
String get cancelRequest => '$trip/tripsharedusers/canceluserrequest';
String get acceptRequest => '$trip/tripsharedusers/acceptuserrequest';
String get rejectRequest => '$trip/tripsharedusers/rejectuserrequest';
String get getTripSharedApplicants =>
    '$trip/tripsharedusers/tripsharedapplicants';
String get canceltrip => '$trip/trip/cancel';
String get getNotification => '$trip/tripsharedusers/user';
String get getPendingCarpoolingTrips =>
    '$trip/tripsharedusers/tripsharedbyuserid';
String get startCarpoolingDriverTrip => '$trip/trip/carpooling';
String get cancelCarpoolingDriverTrip =>
    '$trip/tripsharedusers/cancelcarpoolingdriver';

/// ### Endpoints de Rutas Empresariales
/// - **`businessRoute`**: URL base para rutas empresariales.
/// - **`cancelReservationRoute`**: Endpoint para cancelar reservas.
/// - **`reserveBussinesRoutes`**: Endpoint para reservar rutas.
/// - **`reservationsClients`**: Endpoint para obtener reservas de clientes.
/// - **`reservationsOfUser`**: Endpoint para obtener reservas de usuarios.
String get businessRoute => "$home/management/$deviceLanguage/api";
String get cancelReservationRoute =>
    "$businessRoute/reservebusinessroute/cancel/";
String get reserveBussinesRoutes =>
    "$businessRoute/reservebusinessroute/reserve/";
String get reservationsClients =>
    "$businessRoute/reservebusinessroute/reservationsofclient";
String get reservationsOfUser =>
    "$management/reservebusinessroute/reservationsofuser";
