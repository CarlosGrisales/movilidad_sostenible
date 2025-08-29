import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/controllers/manegement/category_controller.dart';
import 'package:appimotion_plus/controllers/routes/trip_controller.dart';
import 'dart:async';
import 'dart:developer';
import 'package:appimotion_plus/controllers/maps/places_controller.dart';
import 'package:appimotion_plus/models/trips/autocomplete_place_model.dart';
import 'package:appimotion_plus/models/trips/favorite_place_model.dart';
import 'package:appimotion_plus/ui/widgets/custom_searchplace_textfiel.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_dialogs.dart';
import 'package:appimotion_plus/ui/widgets/full_screen_loader.dart';
import 'package:appimotion_plus/ui/providers/providers.dart';
import 'package:appimotion_plus/ui/views/star_trip/widgets/custom_recent_place_card.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:flutter_svg/flutter_svg.dart' show SvgPicture;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'trip_transport_menu.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

/// Clase `SearchPlaceView`.
///
/// Este widget permite al usuario buscar lugares utilizando Google Places API y seleccionar un destino para iniciar un viaje.
///
/// ### Características:
/// - Obtiene la ubicación actual del usuario y la muestra como dirección de origen.
/// - Permite buscar lugares mediante un campo de texto con sugerencias en tiempo real.
/// - Muestra una lista de lugares recientes y resultados de búsqueda.
/// - Navega a la vista de transporte sugerido tras seleccionar un destino.
///
/// ### Ejemplo de uso:
/// ```dart
/// Navigator.push(
///   context,
///   MaterialPageRoute(
///     builder: (context) => const SearchPlaceView(),
///   ),
/// );
/// ```

class SearchPlaceView extends ConsumerStatefulWidget {
  /// Constructor de la clase `SearchPlaceView`.
  const SearchPlaceView({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _SearchPlaceViewState();
}

class _SearchPlaceViewState extends ConsumerState<SearchPlaceView> {
  /// Controlador para el campo de búsqueda.
  TextEditingController searchController = TextEditingController();

  /// Controladores y servicios necesarios.
  late final PlacesApiController placesApiController;
  late final CategoryController categoryController;
  late RegularTripController _tripsController;
  late final CustomDialogs dialogs;

  /// Controladores para las direcciones de origen y destino.
  TextEditingController direccionOrigen = TextEditingController(text: "");
  TextEditingController direccionDestino = TextEditingController();

  /// Lista de lugares favoritos recientes.
  List<FavoritePlaceModel> favoritePlaceList = [];

  /// Variables para la búsqueda y ubicación.
  GooglePrediction? perfilData;
  double? latitude;
  double? longitude;
  double initiallatitude = 0;
  double initiallongitude = 0;
  Position? position;
  String? _country;

  /// Resultados de búsqueda y estados de carga.
  List<dynamic> googleSearchResults = [];
  bool isSearching = false;
  bool isLoadingSuggestions = false;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    placesApiController = ref.read(googleRoutesControllerProvider);
    categoryController = ref.read(categoryControllerProvider);
    _tripsController = ref.read(regularTripControllerProvider);
    dialogs = CustomDialogs(context: context);
    _initialize();
  }

  Future<void> _initialize() async {
    await getCurrentLocation();
    await _getLastestTrip();
  }

  Future<String?> getOriginAddress(double lat, double long) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(lat, long);
      if (placemarks.isNotEmpty) {
        final Placemark place = placemarks[0];
        final viaPrincipal = place.street?.isNotEmpty == true
            ? place.street!
            : place.name ?? "Dirección desconocida";
        return viaPrincipal;
      } else {
        return null;
      }
    } catch (e) {
      debugPrint("Error general al obtener la ubicación: $e");
      return null;
    }
  }

  Future<void> _getLastestTrip() async {
    final List<FavoritePlaceModel> response =
        await _tripsController.getRecentPlacesController(4);
    if (mounted) {
      setState(() {
        favoritePlaceList.clear();
        favoritePlaceList = response;
      });
    }
  }

  Future<String?> getCountryCodeFromCoordinates(
      double latitude, double longitude) async {
    try {
      // Obtener los detalles del lugar usando las coordenadas
      List<Placemark> placemarks =
          await placemarkFromCoordinates(latitude, longitude);

      // Filtrar el país por código de país
      if (placemarks.isNotEmpty) {
        final countryCode = placemarks[0].isoCountryCode; // Código del país
        return countryCode; // Si se encuentra el código, lo retorna
      }
      return null;
    } catch (e) {
      debugPrint("Error al obtener el código del país: $e");
      return null;
    }
  }

  Future<void> getCurrentLocation() async {
    final locationProviderState = ref.read(locationProvider.notifier).state;
    position = await locationProviderState.getMyCurrentLocation();

    if (position != null) {
      // 1. Obtener código de país
      String? countryCode = await getCountryCodeFromCoordinates(
        position!.latitude,
        position!.longitude,
      );

      // 2. Obtener dirección de origen una sola vez
      final direccion = await getOriginAddress(
        position!.latitude,
        position!.longitude,
      );

      if (mounted) {
        setState(() {
          _country = countryCode?.toLowerCase();
          initiallatitude = position!.latitude;
          initiallongitude = position!.longitude;
          direccionOrigen.text = direccion ?? "Ubicación no disponible";
        });
      }
    }
  }

  Future<void> placeSuggestion(String input) async {
    setState(() => isLoadingSuggestions = true);

    googleSearchResults = await placesApiController.placeSuggestionController(
      input: input,
      contryCode: _country ?? '',
      position: position!,
    );

    if (mounted) {
      setState(() {
        isLoadingSuggestions = false;
        isSearching = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),
                    Row(mainAxisAlignment: MainAxisAlignment.start, children: [
                      IconButton(
                        onPressed: () {
                          searchController.clear();
                          direccionDestino.clear();
                          Navigator.of(context).pop();
                        },
                        icon: SvgPicture.asset(
                          'assets/icons/Arrow_back.svg',
                          colorFilter: const ColorFilter.mode(
                              Color(0xFF003087), BlendMode.srcIn),
                          height: 15,
                        ),
                      ),
                    ]),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 10, horizontal: 16),
                      child: Column(
                        mainAxisSize: MainAxisSize
                            .min, // Ajusta el tamaño del Column al contenido
                        crossAxisAlignment: CrossAxisAlignment
                            .stretch, // Asegura que el botón ocupe todo el ancho
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 10, horizontal: 16),
                            child: SearchPlaceTextField(
                              controller: searchController,
                              onPressed: (value) {
                                if (value.isNotEmpty) {
                                  placeSuggestion(value); // Llamada a la API
                                } else {
                                  setState(() {
                                    isSearching = false;
                                  });
                                }
                              },
                              hintText:
                                  AppLocalizations.of(context)!.searchlocation,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 17.0, vertical: 5),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          CustomText(
                            text: isSearching
                                ? AppLocalizations.of(context)!.searchresults
                                : AppLocalizations.of(context)!
                                    .recentdestinations,
                            fontSize: 1.3,
                            textColor: const Color(0xff949695),
                          ),
                        ],
                      ),
                    ),
                    //lugares recientes y lugares encontrados
                    Flexible(
                      child: isLoadingSuggestions
                          ? const Center(child: FullScreenLoader())
                          : ListView.builder(
                              itemCount: isSearching
                                  ? googleSearchResults.length
                                  : favoritePlaceList.length,
                              itemBuilder: (context, index) {
                                if (isSearching) {
                                  final googlePrediction =
                                      googleSearchResults[index];

                                  return CustomPlaceCard(
                                    googlePrediction: googlePrediction,
                                    favoritePlace: null,
                                    icon: SvgPicture.asset(
                                      'assets/icons/Group_116.svg',
                                      height: 20,
                                    ),
                                    seeButtons: false,
                                    destination: true,
                                    onPressed: () async {
                                      FocusScope.of(context).unfocus();
                                      setState(() => isLoading = true);
                                      final placeDetails =
                                          await placesApiController
                                              .placeDetailsController(
                                        placeId: googlePrediction.placeId,
                                      );

                                      if (placeDetails != null) {
                                        final double lat =
                                            placeDetails.location.latitude;
                                        final double lng =
                                            placeDetails.location.longitude;
                                        final String namePlace =
                                            placeDetails.displayName.text;
                                        final String adressPlace =
                                            placeDetails.displayName.text;

                                        searchController.text = namePlace;
                                        direccionDestino.text = adressPlace;
                                        latitude = lat;
                                        longitude = lng;
                                      } else {
                                        log("No se pudieron obtener los detalles del lugar.");
                                      }

                                      final origenValido =
                                          direccionOrigen.text.isNotEmpty &&
                                              direccionOrigen.text !=
                                                  "Ubicación no disponible";

                                      if (!origenValido ||
                                          direccionDestino.text.isEmpty) {
                                        dialogs.errorAlert(
                                          title: "¡Ups!",
                                          description:
                                              AppLocalizations.of(context)!
                                                  .somethingWentWrong,
                                        );
                                        return;
                                      }

                                      try {
                                        final claimsResponse =
                                            await categoryController
                                                .categoryVerifyClaimsController();

                                        final suggestedVehicles =
                                            await categoryController
                                                .categorySuggestedController(
                                          origin: LatLng(initiallatitude,
                                              initiallongitude),
                                          destination:
                                              LatLng(latitude!, longitude!),
                                        );

                                        await Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                TripTransportMenu(
                                              futureCategoryClaims:
                                                  Future.value(claimsResponse),
                                              futureCategorySuggested:
                                                  Future.value(
                                                      suggestedVehicles),
                                              direccionOrigen: direccionOrigen,
                                              direccionDestino:
                                                  direccionDestino,
                                              latitudOrigen: initiallatitude,
                                              latitudDestino: latitude!,
                                              longitudOrigen: initiallongitude,
                                              longitudDestino: longitude!,
                                            ),
                                          ),
                                        ).then((_) async {
                                          searchController.clear();
                                          direccionDestino.clear();
                                        });
                                      } catch (e) {
                                        debugPrint("Error en flujo: $e");
                                      } finally {
                                        setState(() => isLoading = false);
                                      }
                                    },
                                  );
                                } else {
                                  final FavoritePlaceModel place =
                                      favoritePlaceList[index];

                                  return CustomPlaceCard(
                                    favoritePlace: place,
                                    googlePrediction: null,
                                    icon: SvgPicture.asset(
                                      'assets/icons/Group_116.svg',
                                      height: 20,
                                    ),
                                    seeButtons: false,
                                    destination: true,
                                    onPressed: () async {
                                      FocusScope.of(context).unfocus();
                                      setState(() => isLoading = true);
                                      searchController.text = place.namePlace;
                                      latitude = place.latitude;
                                      longitude = place.longitude;
                                      direccionDestino.text = place.namePlace;

                                      final origenValido =
                                          direccionOrigen.text.isNotEmpty &&
                                              direccionOrigen.text !=
                                                  "Ubicación no disponible";

                                      if (!origenValido ||
                                          direccionDestino.text.isEmpty) {
                                        dialogs.errorAlert(
                                          title: "¡Ups!",
                                          description:
                                              AppLocalizations.of(context)!
                                                  .somethingWentWrong,
                                        );
                                        return;
                                      }

                                      try {
                                        final claimsResponse =
                                            await categoryController
                                                .categoryVerifyClaimsController();

                                        final suggestedVehicles =
                                            await categoryController
                                                .categorySuggestedController(
                                          origin: LatLng(initiallatitude,
                                              initiallongitude),
                                          destination:
                                              LatLng(latitude!, longitude!),
                                        );

                                        await Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                TripTransportMenu(
                                              futureCategoryClaims:
                                                  Future.value(claimsResponse),
                                              futureCategorySuggested:
                                                  Future.value(
                                                      suggestedVehicles),
                                              direccionOrigen: direccionOrigen,
                                              direccionDestino:
                                                  direccionDestino,
                                              latitudOrigen: initiallatitude,
                                              latitudDestino: latitude!,
                                              longitudOrigen: initiallongitude,
                                              longitudDestino: longitude!,
                                            ),
                                          ),
                                        ).then((_) {
                                          searchController.clear();
                                          direccionDestino.clear();
                                        });
                                      } catch (e) {
                                        debugPrint("Error en flujo: $e");
                                      } finally {
                                        setState(() => isLoading = false);
                                      }
                                    },
                                  );
                                }
                              },
                            ),
                    )
                  ],
                ),
              ),
            ),
          ),
          if (isLoading)
            Container(
              color: Colors.black54,
              child: const Center(
                child: FullScreenLoader(),
              ),
            ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    searchController.clear();
    direccionOrigen.clear();
    direccionDestino.clear();
    searchController.dispose();
    direccionOrigen.dispose();
    direccionDestino.dispose();
    super.dispose();
  }
}
