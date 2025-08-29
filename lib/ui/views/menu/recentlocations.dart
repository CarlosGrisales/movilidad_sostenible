import 'package:appimotion_plus/controllers/preferences/user_data_prefs.dart';
import 'package:appimotion_plus/controllers/routes/trip_controller.dart';
import 'package:appimotion_plus/models/trips/favorite_place_model.dart';
import 'package:appimotion_plus/ui/views/menu/widgets/custom_cardlocations.dart';
import 'package:flutter/material.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:geocoding/geocoding.dart';
import '../../widgets/custom_text_style.dart';

/// Clase `Recentlocations`.
///
/// Este widget muestra una lista de ubicaciones recientes visitadas por el usuario.
/// Recupera las ubicaciones desde un controlador y las muestra en una lista con sus direcciones.
///
/// ### Características:
/// - Recupera las ubicaciones recientes desde un controlador.
/// - Convierte coordenadas en direcciones legibles.
/// - Muestra una lista de ubicaciones recientes con sus nombres y direcciones.
/// - Diseño responsivo para adaptarse a diferentes tamaños de pantalla.
///
/// ### Métodos principales:
/// - **`initState`**: Inicializa el token del usuario y recupera las ubicaciones recientes.
/// - **`_initializeToken`**: Obtiene el token del usuario desde las preferencias.
/// - **`_getLastestTrip`**: Recupera las ubicaciones recientes desde el controlador.
/// - **`_getAddressFromCoordinates`**: Convierte coordenadas en direcciones legibles.
/// - **`build`**: Construye la interfaz de usuario con una lista de ubicaciones.
///
/// ### Parámetros:
/// - Este widget no recibe parámetros adicionales.
class Recentlocations extends StatefulWidget {
  /// Constructor de la clase `Recentlocations`.
  const Recentlocations({
    Key? key,
  }) : super(key: key);

  @override
  State<Recentlocations> createState() => _RecentlocationsState();
}

class _RecentlocationsState extends State<Recentlocations> {
  /// Preferencias de datos del usuario.
  final userDataPrefs = UserDataPrefs();

  /// Token del usuario.
  String? token;

  /// Lista de ubicaciones recientes.
  List<FavoritePlaceModel> favoritePlaceList = [];

  /// Controlador para manejar los viajes regulares.
  late RegularTripController _tripsController;

  @override
  void initState() {
    super.initState();
    _initializeToken();
  }

  Future<void> _initializeToken() async {
    token = await userDataPrefs.getUserToken();
    await _getLastestTrip();
  }

  Future<void> _getLastestTrip() async {
    final List<FavoritePlaceModel> response =
        await _tripsController.getRecentPlacesController(5);
    setState(() {
      favoritePlaceList = response;
    });
  }

  Future<String> _getAddressFromCoordinates(
      double latitude, double longitude) async {
    try {
      List<Placemark> placemarks =
          await placemarkFromCoordinates(latitude, longitude);
      if (placemarks.isNotEmpty) {
        return placemarks[0].street ?? "Unknown Address";
      } else {
        return "Unknown Address";
      }
    } catch (e) {
      debugPrint("Error getting address: $e");
      return "Unknown Address";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        body: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
            padding: const EdgeInsets.only(top: 50),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: () async {
                    Navigator.of(context).pop(true);
                  },
                  icon: const Icon(
                    Icons.arrow_back,
                    color: Color(0xFF003087),
                  ),
                ),
                CustomText(
                  text: AppLocalizations.of(context)!.recentlocations,
                  fontSize: 2.7,
                  isBold: true,
                  textColor: const Color(0xFF003087),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(width: 48),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: favoritePlaceList.length,
              itemBuilder: (context, index) {
                final FavoritePlaceModel travelHistory =
                    favoritePlaceList[index];
                double latitude = travelHistory.latitude;
                double longitude = travelHistory.longitude;

                return FutureBuilder<String>(
                  future: _getAddressFromCoordinates(latitude, longitude),
                  builder: (context, snapshot) {
                    if (favoritePlaceList.isNotEmpty) {
                      return CustomCardlocations(
                          ruta: travelHistory.namePlace,
                          adress: snapshot.data ?? "Unknown Address");
                    } else {
                      return const SizedBox();
                    }
                  },
                );
              },
            ),
          )
        ]));
  }
}
