import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/controllers/manegement/category_controller.dart';
import 'package:appimotion_plus/controllers/preferences/user_data_prefs.dart';
import 'package:appimotion_plus/models/trips/favorite_place_model.dart';
import 'package:appimotion_plus/ui/providers/location/location_provider.dart';
import 'package:appimotion_plus/ui/providers/utils_home/favorite_place_provider.dart';
import 'package:appimotion_plus/ui/views/star_trip/trip_transport_menu.dart';
import 'package:appimotion_plus/ui/views/star_trip/widgets/custom_recent_place_card.dart';
import 'package:appimotion_plus/ui/views/utils_home/dialogs/favorite_trip_dialog.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/ui/widgets/full_screen_loader.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'widgets/custom_favorite_place_card.dart';
import 'package:appimotion_plus/ui/widgets/custom_searchplace_textfiel.dart';
import 'package:appimotion_plus/controllers/maps/places_controller.dart';

/// Clase `FavoriteHomeView`.
///
/// Este widget representa la vista principal para gestionar lugares favoritos.
///
/// ### Características:
/// - Permite buscar lugares mediante sugerencias de Google Places.
/// - Muestra una lista de lugares favoritos.
/// - Permite agregar, editar o eliminar lugares favoritos.
/// - Navega a un destino seleccionado.
///

class FavoriteHomeView extends ConsumerStatefulWidget {
  const FavoriteHomeView({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _FavoriteHomeViewState();
}

class _FavoriteHomeViewState extends ConsumerState<FavoriteHomeView> {
  List<FavoritePlaceModel> favoritePlaceList = [];
  late int headquarterInt = 0;
  TextEditingController searchController = TextEditingController();
  final userDataPrefs = UserDataPrefs();
  double? latitude;
  double? longitude;
  String? addressFavorite;
  late final CategoryController _categoryController;
  late final PlacesApiController placesApiController;
  TextEditingController direccionOrigen = TextEditingController(text: "");
  TextEditingController direccionDestino = TextEditingController();
  double initiallatitude = 0;
  double initiallongitude = 0;
  Position? position;
  String? _country;
  bool isLoadingSuggestions = false;
  List<dynamic> googleSearchResults = [];
  bool isSearching = false;

  @override
  void initState() {
    super.initState();
    _categoryController = ref.read(categoryControllerProvider);
    getCurrentLocation();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(favoritePlaceProvider.notifier).getFavoritePlace();
    });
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

      setState(() {
        _country = countryCode?.toLowerCase();
        initiallatitude = position!.latitude;
        initiallongitude = position!.longitude;
        direccionOrigen.text = direccion ?? "Ubicación no disponible";
      });
    }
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

  Future<void> placeSuggestion(String input) async {
    setState(() => isLoadingSuggestions = true);

    googleSearchResults = await placesApiController.placeSuggestionController(
      input: input,
      contryCode: _country ?? '',
      position: position!,
    );

    setState(() {
      isLoadingSuggestions = false;
      isSearching = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final data = ref.watch(favoritePlaceProvider);

    return Scaffold(
      appBar: AppBar(
        title: CustomText(
          text: AppLocalizations.of(context)!.myfavoritedestinations,
          fontSize: 2.5,
          textAlign: TextAlign.center,
          isBold: true,
        ),
        foregroundColor: const Color(0xFF003087),
        centerTitle: true,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(true),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SearchPlaceTextField(
              controller: searchController,
              onPressed: (value) {
                if (value.isNotEmpty) {
                  placeSuggestion(value);
                } else {
                  setState(() {
                    isSearching = false;
                    googleSearchResults.clear();
                  });
                }
              },
              hintText: AppLocalizations.of(context)!.searchlocation,
            ),
          ),
          Expanded(
            child: isLoadingSuggestions
                ? const Center(child: FullScreenLoader())
                : isSearching
                    ? _buildGoogleSuggestionsList()
                    : _buildFavoritePlacesList(data),
          ),
        ],
      ),
    );
  }

  Widget _buildGoogleSuggestionsList() {
    final tripDialog = FavoriteTripDialog(context: context);
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: googleSearchResults.length,
      itemBuilder: (context, index) {
        final googlePrediction = googleSearchResults[index];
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
            final placeDetails =
                await placesApiController.placeDetailsController(
              placeId: googlePrediction.placeId,
            );

            if (placeDetails != null) {
              final lat = placeDetails.location.latitude;
              final lng = placeDetails.location.longitude;
              final address = placeDetails.displayName.text;

              setState(() {
                latitude = lat;
                longitude = lng;
                addressFavorite = address;
              });
              tripDialog.showFavoriteTrip(
                  FavoritePlaceModel(
                    latitude: lat,
                    longitude: lng,
                    addressDestination: address,
                    namePlace: '',
                  ),
                  true);
              setState(() {
                isSearching = false;
                googleSearchResults.clear();
                searchController.clear();
              });

              await ref.read(favoritePlaceProvider.notifier).getFavoritePlace();
            }
          },
        );
      },
    );
  }

  Widget _buildFavoritePlacesList(dynamic data) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: data.listFavorite?.length ?? 0,
      itemBuilder: (context, index) {
        final favorite = data.listFavorite![index];
        final isHeadquarter = index < data.heaquart;
        final tripDialog = FavoriteTripDialog(context: context);
        return FavoritePlaceCard(
          favoritePlace: favorite,
          icon: isHeadquarter
              ? SvgPicture.asset('assets/icons/pushPins.svg', height: 20)
              : const Icon(Icons.favorite, color: Color(0xff003087)),
          seeButtons: !isHeadquarter,
          destination: !isHeadquarter,
          onPressed: () async {
            await navigatorTransporTrip(
              favorite.addressDestination,
              favorite.latitude,
              favorite.longitude,
            );
          },
          onPressedDelete: isHeadquarter
              ? null
              : () async {
                  await ref
                      .read(favoritePlaceProvider.notifier)
                      .deleteFavoritePlace(favorite.id!);
                },
          onPressedEdit: isHeadquarter
              ? null
              : () async {
                  tripDialog.showFavoriteTrip(favorite, false);
                },
        );
      },
    );
  }

  Future<void> navigatorTransporTrip(
      String destino, double lat, double lon) async {
    try {
      direccionOrigen.text = (await getOriginAddress(
        position!.latitude,
        position!.longitude,
      ))!;
      direccionDestino.text = destino;

      // 1. Verifica la sesión primero
      final claimsResponse =
          await _categoryController.categoryVerifyClaimsController();

      // 2. Si no hubo error (ej: 401), continúa con sugerencias
      final suggestedVehicles =
          await _categoryController.categorySuggestedController(
        origin: LatLng(initiallatitude, initiallongitude),
        destination: LatLng(lat, lon),
      );

      // 3. Solo aquí navega si todo fue exitoso
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => TripTransportMenu(
            futureCategoryClaims: Future.value(claimsResponse),
            futureCategorySuggested: Future.value(suggestedVehicles),
            direccionOrigen: direccionOrigen,
            direccionDestino: direccionDestino,
            latitudOrigen: initiallatitude,
            longitudOrigen: initiallongitude,
            latitudDestino: lat,
            longitudDestino: lon,
          ),
        ),
      );
    } catch (e) {
      debugPrint("Error al verificar sesión o sugerencias: $e");
      // Aquí no hace falta mostrar diálogo, ya lo hizo categoryVerifyClaims en caso de 401
      // Puedes mostrar un Snackbar si es otro tipo de error
    }
  }
}
