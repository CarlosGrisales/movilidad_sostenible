import 'package:appimotion_plus/ui/providers/storage/local_storage_provider.dart';
import 'package:appimotion_plus/utils/helpers/hours_centralizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_dialogs.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_progress_dialog.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_session_dialogs.dart';
import 'package:appimotion_plus/ui/widgets/providers/dialgos_provider.dart';
import 'package:appimotion_plus/config/providers/app_localizations_provider.dart';
import 'package:appimotion_plus/controllers/controllers.dart';
import 'package:appimotion_plus/models/routes/travelhistory.dart';
import 'package:appimotion_plus/models/trips/favorite_place_model.dart';
import 'package:appimotion_plus/models/trips/trip.dart';
import 'package:appimotion_plus/models/trips/validate_user_in_trip.dart';
import 'package:appimotion_plus/services/local_storage/travel_service.dart';

/// Proveedor de `RegularTripController` utilizando Riverpod.
/// Este proveedor inyecta las dependencias necesarias para el controlador,
/// como los servicios de viajes, diálogos personalizados y localización.
final regularTripControllerProvider = Provider<RegularTripController>((ref) {
  final customDialogs = ref.watch(customDialogsProvider);
  final customSessionDialogs = ref.watch(customSessionDialogsProvider);
  final customProgressDialog = ref.watch(customProgressDialogProvider);
  final appLocalizations = ref.watch(appLocalizationsProvider);
  final travelDatabase = ref.watch(travelDatabaseProvider);

  return RegularTripController(
    TripService(),
    customDialogs,
    customSessionDialogs,
    customProgressDialog,
    TravelService(db: travelDatabase),
    appLocalizations,
  );
});

/// Controlador para manejar la lógica relacionada con los viajes regulares.
///
/// Este controlador interactúa con el servicio `TripService` para realizar solicitudes
/// al backend y procesar los datos relacionados con viajes, historial y lugares favoritos.
class RegularTripController {
  final TripService _tripService;
  final CustomDialogs _customDialogs;
  final CustomSessionDialogs _customSessionDialogs;
  final CustomProgressDialog _customProgressDialog;
  final TravelService _travelService;
  final AppLocalizations _appLocalizations;

  /// Constructor del controlador `RegularTripController`.
  ///
  /// Recibe las dependencias necesarias para manejar los viajes regulares.
  RegularTripController(
    this._tripService,
    this._customDialogs,
    this._customSessionDialogs,
    this._customProgressDialog,
    this._travelService,
    this._appLocalizations,
  );

  /// Centraliza el manejo de errores HTTP.
  ///
  /// [statusCode]: Código de estado HTTP recibido en la respuesta.
  /// [message]: Mensaje opcional para mostrar en caso de error.
  void _handleHttpError(int statusCode, [String? message]) {
    if (statusCode == 401) {
      _customSessionDialogs.showSessionExpiredDialog();
    } else {
      _customDialogs.errorAlert(
        title: "¡Ups!",
        description: statusCode == 500
            ? _appLocalizations.servererror
            : message ?? _appLocalizations.somethingWentWrong,
      );
    }
  }

  /// Método para iniciar un viaje.
  ///
  /// [tripDuration]: Duración estimada del viaje.
  /// [tripSharedId]: ID del viaje compartido (opcional).
  /// [dateTimeEnd]: Fecha y hora de finalización del viaje.
  /// [vehicleTypeId]: ID del tipo de vehículo.
  /// [tripType]: Tipo de viaje.
  /// [timeZone]: Zona horaria.
  /// [direccionOrigen]: Dirección de origen.
  /// [latitudOrigen]: Latitud de origen.
  /// [longitudOrigen]: Longitud de origen.
  /// [direccionDestino]: Dirección de destino.
  /// [latitudDestino]: Latitud de destino.
  /// [longitudDestino]: Longitud de destino.
  /// [reservationId]: ID de la reserva (opcional).
  ///
  /// Retorna el ID del viaje si la operación es exitosa, de lo contrario `null`.
  Future<String?> startTripController({
    required double tripDuration,
    String? tripSharedId,
    required String dateTimeEnd,
    required String vehicleTypeId,
    required int tripType,
    required String timeZone,
    required String direccionOrigen,
    required double latitudOrigen,
    required double longitudOrigen,
    required String direccionDestino,
    required double latitudDestino,
    required double longitudDestino,
    String? reservationId,
  }) async {
    try {
      _customProgressDialog.show();
      String dateTimeStart = HoursCentralization.getCurrentUtcNow();
      final responseGetTrip = await _tripService.lastTripService();
      final responseDataGetTrip = json.decode(responseGetTrip.body);
      if (responseGetTrip.statusCode == 409) {
        _customProgressDialog.dissmiss();
        _handleHttpError(
            responseGetTrip.statusCode, responseDataGetTrip["Message"]);
        return null;
      }
      final trip = CreateTripModel(
        tripDuration: tripDuration,
        tripSharedId: tripSharedId,
        dateTimeStart: dateTimeStart,
        dateTimeEnd: dateTimeEnd,
        tripType: tripType,
        vehicleTypeId: vehicleTypeId,
        timeZone: timeZone,
        reservationId: reservationId,
        currentTripLocation: TripLocationModel(
          latitude: latitudOrigen,
          longitude: longitudOrigen,
          adress: direccionOrigen,
        ),
        finalTripLocation: TripLocationModel(
          latitude: latitudDestino,
          longitude: longitudDestino,
          adress: direccionDestino,
        ),
      );

      final response = await _tripService.createTripService(trip);
      if (response.statusCode != 200 && response.statusCode != 201) {
        _customProgressDialog.dissmiss();
        _handleHttpError(response.statusCode);
        return null;
      }

      final responseData = json.decode(response.body);
      String id = responseData['data']['id'];
      double currentLocationLat =
          responseData['data']['currentTripLocation']['latitude'];
      double currentLocationLong =
          responseData['data']['currentTripLocation']['longitude'];

      await TravelDataPrefs().setTripId(id);
      await TravelDataPrefs().setCurrentLocationLat(currentLocationLat);
      await TravelDataPrefs().setCurrentLocationLong(currentLocationLong);
      _customProgressDialog.dissmiss();
      return id;
    } catch (e) {
      _customProgressDialog.dissmiss();
      _customDialogs.errorAlert(
          title: "¡Ups!", description: _appLocalizations.somethingWentWrong);
      return null;
    }
  }

  /// Método para finalizar un viaje.
  ///
  /// [endTrip]: Objeto `EndTrip` que contiene los datos necesarios para finalizar el viaje.
  ///
  /// Retorna un objeto `TripIndicators` si la operación es exitosa, de lo contrario `null`.
  Future<TripIndicators?> endTripController({required EndTrip endTrip}) async {
    try {
      _customProgressDialog.show();
      final response =
          await _tripService.finishTripService(endTripData: endTrip);
      if (response.statusCode != 200 && response.statusCode != 201) {
        _customProgressDialog.dissmiss();
        _handleHttpError(
            response.statusCode, _appLocalizations.errorEndingTrip);
        return null;
      }

      await TravelDataPrefs().clearTravelData();
      await _travelService.clearTable();
      _customProgressDialog.dissmiss();
      return tripIndicatorsFromJson(response.body);
    } catch (e) {
      _customProgressDialog.dissmiss();
      _customDialogs.errorAlert(
          title: "¡Ups!", description: _appLocalizations.errorEndingTrip);
    }
    return null;
  }

  /// Método para obtener el historial de viajes.
  ///
  /// Retorna una lista de objetos `TravelHistoryModel` si la operación es exitosa, de lo contrario una lista vacía.
  Future<List<TravelHistoryModel>> getTripHistoryController() async {
    List<TravelHistoryModel> listTravelHistory = [];
    try {
      _customProgressDialog.show();
      final response = await _tripService.tripHistoryService();
      if (response.statusCode != 200) {
        _customProgressDialog.dissmiss();
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        _handleHttpError(response.statusCode, responseBody['Message']);
        return listTravelHistory;
      }

      final List<dynamic> userData = jsonDecode(response.body)['data'];
      listTravelHistory = userData
          .map((usersData) => TravelHistoryModel.fromJson(usersData))
          .toList();
      _customProgressDialog.dissmiss();
      return listTravelHistory;
    } catch (e) {
      _customProgressDialog.dissmiss();
      _customDialogs.errorAlert(
          title: "¡Ups!", description: _appLocalizations.somethingWentWrong);
      return listTravelHistory;
    }
  }

  /// Método para obtener los lugares recientes.
  ///
  /// [amount]: Cantidad de lugares recientes a obtener.
  ///
  /// Retorna una lista de objetos `FavoritePlaceModel` si la operación es exitosa, de lo contrario una lista vacía.
  Future<List<FavoritePlaceModel>> getRecentPlacesController(int amount) async {
    List<FavoritePlaceModel> favoritePlaceInfo = [];

    try {
      final response = await _tripService.recentPlacesService(amount);
      final Map<String, dynamic> responseData = json.decode(response.body);
      if (response.statusCode != 200 && response.statusCode != 201) {
        _handleHttpError(response.statusCode, responseData["Message"]);
        return favoritePlaceInfo;
      }

      for (var item in responseData["data"]) {
        favoritePlaceInfo.add(FavoritePlaceModel(
            latitude: item["latitude"],
            longitude: item["longitude"],
            addressDestination: "",
            namePlace: item["adress"]));
      }

      return favoritePlaceInfo;
    } catch (e) {
      _customDialogs.errorAlert(
        title: "¡Ups!",
        description: _appLocalizations.somethingWentWrong,
      );
    }
    return favoritePlaceInfo;
  }

  /// Método para obtener el último viaje.
  ///
  /// Retorna un objeto `DataDto` si la operación es exitosa, de lo contrario `null`.
  Future<DataDto?> getLastTripController() async {
    try {
      final response = await _tripService.lastTripService();
      if (response.statusCode != 200 &&
          response.statusCode != 201 &&
          response.statusCode != 409 &&
          response.statusCode != 400) {
        _handleHttpError(response.statusCode);
        return null;
      }
      final data = validateTripFromJson(response.body);
      if (data.data.type != 0) {
        final String? tripId = data.data.dataDto!.id;
        await TravelDataPrefs().setTripId(tripId!);
        return DataDto(
            finalTripLocation: TripLocationLatLong(
                latitude: data.data.dataDto!.finalTripLocation!.latitude,
                longitude: data.data.dataDto!.finalTripLocation!.longitude,
                adress: data.data.dataDto!.finalTripLocation!.adress),
            vehicleType: VehicleType(
                vehicleTypeId: data.data.dataDto!.vehicleType!.vehicleTypeId,
                transportationName:
                    data.data.dataDto!.vehicleType!.transportationName,
                transportationPoints:
                    data.data.dataDto!.vehicleType!.transportationPoints),
            tripType: data.data.dataDto!.tripType,
            carpooling: Carpooling(
                tripSharedId: data.data.dataDto!.carpooling!.tripSharedId));
      } else {
        log("Actualmente no tiene viajes en progreso");
      }
    } catch (e) {
      log("algo salio mal al obtener el ultimo viaje: $e");
    }
    return null;
  }
}
