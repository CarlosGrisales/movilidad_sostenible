import 'package:appimotion_plus/services/local_storage/geocoding_service.dart';
import 'package:appimotion_plus/utils/pipes/get_destination_location.dart';
import 'package:flutter/material.dart';

import '../../../../models/trips/favorite_place_model.dart';
import '../../../widgets/custom_text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Clase `FavoritePlaceCard`.
///
/// Este widget representa una tarjeta para mostrar información de un lugar favorito.
///
/// ### Características:
/// - Muestra el nombre y la dirección del lugar favorito.
/// - Incluye un ícono principal y botones opcionales para editar o eliminar.
/// - Permite navegar al lugar favorito mediante un botón de acción.
///

class FavoritePlaceCard extends StatefulWidget {
  const FavoritePlaceCard({
    super.key,
    required this.favoritePlace,
    required this.seeButtons,
    required this.icon,
    this.onPressedDelete,
    this.onPressedEdit,
    this.onPressed,
    required this.destination,
  });

  final FavoritePlaceModel favoritePlace;
  final bool seeButtons;
  final Widget icon;
  final VoidCallback? onPressed;
  final VoidCallback? onPressedDelete;
  final VoidCallback? onPressedEdit;
  final bool destination;

  @override
  State<FavoritePlaceCard> createState() => _FavoritePlaceCardState();
}

class _FavoritePlaceCardState extends State<FavoritePlaceCard> {
  String destination = '';

  @override
  void initState() {
    super.initState();
    _getDestination();
  }

  _getDestination() async {
    if (widget.destination) {
      // Crea una instancia de GeocodingService
      final geocodingService = GeocodingService();

      // Pasa la instancia como tercer argumento
      destination = await getDestinationLocation(
        widget.favoritePlace.latitude,
        widget.favoritePlace.longitude,
        geocodingService,
      );
    } else {
      destination = widget.favoritePlace.addressDestination;
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Stack(
      children: [
        Container(
          padding: widget.seeButtons
              ? EdgeInsets.only(bottom: size.height * 0.016)
              : null,
          margin: widget.seeButtons
              ? EdgeInsets.symmetric(
                  horizontal: size.height * 0.035, vertical: 16)
              : EdgeInsets.symmetric(
                  horizontal: size.height * 0.035, vertical: 8),
          decoration: BoxDecoration(
            border: Border.all(
                color: const Color.fromARGB(255, 23, 110, 182), width: 1.8),
            borderRadius: BorderRadius.circular(50.0),
          ),
          child: ListTile(
            title: CustomText(
              text: widget.favoritePlace.namePlace,
              fontSize: 2,
              maxLines: 2,
              isBold: true,
            ),
            subtitle: CustomText(
              text: destination,
              fontSize: 1.5,
              isBold: false,
              maxLines: 2,
              textColor: const Color(0xff0099FF),
            ),
            trailing: Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: GestureDetector(
                onTap: widget.onPressed,
                child: SvgPicture.asset(
                  'assets/icons/Go_small.svg',
                  color: Colors.red,
                  height: 45,
                ),
              ),
            ),
            leading: widget.icon,
          ),
        ),
        widget.seeButtons
            ? Positioned(
                right: size.width * 0.25,
                bottom: size.height * -0.022,
                child: GestureDetector(
                  onTap: widget.onPressedDelete,
                  child: SvgPicture.asset(
                    'assets/icons/Line_delete_40.svg',
                  ),
                ),
              )
            : Container(),
        widget.seeButtons
            ? Positioned(
                right: size.width * 0.1,
                bottom: size.height * -0.022,
                child: GestureDetector(
                  onTap: widget.onPressedEdit,
                  child: SvgPicture.asset(
                    'assets/icons/Line_edit_40.svg',
                  ),
                ),
              )
            : Container(),
      ],
    );
  }
}
