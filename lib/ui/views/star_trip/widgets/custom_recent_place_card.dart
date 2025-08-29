import 'package:appimotion_plus/models/trips/autocomplete_place_model.dart';
import 'package:appimotion_plus/services/local_storage/geocoding_service.dart';
import 'package:appimotion_plus/utils/pipes/get_destination_location.dart';
import 'package:flutter/material.dart';
import '../../../../models/trips/favorite_place_model.dart';
import '../../../widgets/custom_text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Clase `CustomPlaceCard`.
///
/// Este widget representa una tarjeta personalizada que muestra información sobre un lugar favorito o una predicción de Google Places.
///
/// ### Características:
/// - Muestra el nombre y la dirección del lugar.
/// - Permite realizar acciones como editar o eliminar el lugar.
/// - Admite tanto lugares favoritos como predicciones de Google Places.
/// - Personaliza el diseño con un ícono principal y botones opcionales.
///
/// ### Parámetros:
/// - **`favoritePlace`** *(opcional)*: Modelo del lugar favorito.
/// - **`googlePrediction`** *(opcional)*: Predicción de Google Places.
/// - **`seeButtons`**: Indica si se deben mostrar los botones de editar y eliminar.
/// - **`icon`**: Widget que representa el ícono principal de la tarjeta.
/// - **`onPressed`** *(opcional)*: Acción al presionar la tarjeta.
/// - **`onPressedDelete`** *(opcional)*: Acción al presionar el botón de eliminar.
/// - **`onPressedEdit`** *(opcional)*: Acción al presionar el botón de editar.
/// - **`destination`**: Indica si el lugar es un destino.
///
/// ### Ejemplo de uso:
/// ```dart
/// CustomPlaceCard(
///   favoritePlace: favoritePlaceModel,
///   seeButtons: true,
///   icon: Icon(Icons.place),
///   onPressed: () {
///     print("Tarjeta presionada");
///   },
///   onPressedDelete: () {
///     print("Eliminar lugar");
///   },
///   onPressedEdit: () {
///     print("Editar lugar");
///   },
///   destination: true,
/// )
/// ```

class CustomPlaceCard extends StatefulWidget {
  /// Modelo del lugar favorito (opcional).
  final FavoritePlaceModel? favoritePlace;

  /// Predicción de Google Places (opcional).
  final GooglePrediction? googlePrediction;

  /// Indica si se deben mostrar los botones de editar y eliminar.
  final bool seeButtons;

  /// Ícono principal de la tarjeta.
  final Widget icon;

  /// Acción al presionar la tarjeta (opcional).
  final VoidCallback? onPressed;

  /// Acción al presionar el botón de eliminar (opcional).
  final VoidCallback? onPressedDelete;

  /// Acción al presionar el botón de editar (opcional).
  final VoidCallback? onPressedEdit;

  /// Indica si el lugar es un destino.
  final bool destination;

  /// Constructor de la clase `CustomPlaceCard`.
  const CustomPlaceCard({
    super.key,
    this.favoritePlace,
    this.googlePrediction,
    required this.seeButtons,
    required this.icon,
    this.onPressedDelete,
    this.onPressedEdit,
    this.onPressed,
    required this.destination,
  });

  @override
  State<CustomPlaceCard> createState() => _CustomPlaceCardState();
}

class _CustomPlaceCardState extends State<CustomPlaceCard> {
  /// Texto que representa la dirección del destino.
  String destinationText = '';

  /// Texto que representa el nombre del lugar.
  String nameText = '';

  @override
  void initState() {
    super.initState();
    _initTexts();
  }

  _initTexts() async {
    if (widget.favoritePlace != null) {
      nameText = widget.favoritePlace!.namePlace;

      if (widget.destination) {
        // Crea una instancia de GeocodingService
        final geocodingService = GeocodingService();

        // Pasa la instancia como tercer argumento
        destinationText = await getDestinationLocation(
          widget.favoritePlace!.latitude,
          widget.favoritePlace!.longitude,
          geocodingService,
        );
      } else {
        destinationText = widget.favoritePlace!.addressDestination;
      }
    } else if (widget.googlePrediction != null) {
      nameText = widget.googlePrediction!.mainText;
      destinationText = widget.googlePrediction!.secondaryText;
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            children: [
              InkWell(
                onTap: widget.onPressed,
                child: ListTile(
                  title: CustomText(
                    text: nameText,
                    fontSize: 2,
                    maxLines: 2,
                    isBold: true,
                    textColor: const Color(0xff393838),
                  ),
                  subtitle: CustomText(
                    text: destinationText,
                    fontSize: 1.5,
                    isBold: false,
                    maxLines: 2,
                    textColor: const Color(0xff949695),
                  ),
                  trailing: const Padding(
                    padding: EdgeInsets.only(bottom: 10),
                    child: Icon(
                      Icons.add_circle_outline,
                      color: Color(0xFF003087),
                    ),
                  ),
                  leading: widget.icon,
                ),
              ),
              const Divider(),
            ],
          ),
        ),
        if (widget.seeButtons) ...[
          Positioned(
            right: size.width * 0.25,
            bottom: size.height * -0.022,
            child: GestureDetector(
              onTap: widget.onPressedDelete,
              child: SvgPicture.asset('assets/icons/Line_delete_40.svg'),
            ),
          ),
          Positioned(
            right: size.width * 0.1,
            bottom: size.height * -0.022,
            child: GestureDetector(
              onTap: widget.onPressedEdit,
              child: SvgPicture.asset('assets/icons/Line_edit_40.svg'),
            ),
          ),
        ],
      ],
    );
  }
}
