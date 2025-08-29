import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/utils/responsive.dart';
import 'package:flutter/material.dart';

import 'package:flutter_svg/flutter_svg.dart' show SvgPicture;

/// Clase `HeaderTravelHistory`.
///
/// Este widget representa un encabezado para mostrar información del historial de viajes.
/// Incluye un ícono representativo, un título, un subtítulo (opcional) y la cantidad de puntos acumulados.
///
/// ### Características:
/// - Muestra un ícono dinámico basado en el tipo de viaje (`titul`) o el medio de transporte (`vehicle`).
/// - Presenta un diseño limpio y estilizado con texto y colores personalizados.
/// - Es responsivo y se adapta a diferentes tamaños de pantalla.
///
/// ### Parámetros:
/// - **`titul`**: Título del viaje (obligatorio).
/// - **`vehicle`**: Medio de transporte utilizado en el viaje (obligatorio).
/// - **`points`**: Puntos acumulados en el viaje (obligatorio).
class HeaderTravelHistory extends StatefulWidget {
  /// Título del viaje.
  final String titul;

  /// Medio de transporte utilizado en el viaje.
  final String vehicle;

  /// Puntos acumulados en el viaje.
  final double points;

  /// Constructor de la clase `HeaderTravelHistory`.
  ///
  /// ### Parámetros:
  /// - **`titul`**: Título del viaje (obligatorio).
  /// - **`vehicle`**: Medio de transporte utilizado (obligatorio).
  /// - **`points`**: Puntos acumulados (obligatorio).
  const HeaderTravelHistory({
    Key? key,
    required this.titul,
    required this.vehicle,
    required this.points,
  }) : super(key: key);

  @override
  State<HeaderTravelHistory> createState() => _HeaderTravelHistoryState();
}

class _HeaderTravelHistoryState extends State<HeaderTravelHistory> {
  /// Ruta del ícono dinámico basado en el tipo de viaje o medio de transporte.
  String? icon;

  /// Método para determinar el ícono correspondiente según el título o el medio de transporte.
  Future<void> _getIcon() async {
    // Validar primero la variable 'titul'
    if (widget.titul.contains("Teletrabajo") ||
        widget.titul.contains("Remote work")) {
      icon = 'assets/icons/Telecommuting.svg';
    } else if (widget.titul.contains("Empresarial") ||
        widget.titul.contains("empresarial") ||
        widget.titul.contains("Business route")) {
      icon = 'assets/icons/bussinesRoute.svg';
    } else {
      // Si no coincide con 'Teletrabajo' o 'Empresarial', validar 'iconVehicle'
      if (widget.vehicle.contains("Vehículo") ||
          widget.vehicle.contains("Car")) {
        icon = 'assets/icons/vehicle.svg';
      } else if (widget.vehicle.contains("Caminata") ||
          widget.vehicle.contains("Walking")) {
        icon = 'assets/icons/walk.svg';
      } else if (widget.vehicle.contains("Bicicleta") ||
          widget.vehicle.contains("Bike")) {
        icon = 'assets/icons/bicycle.svg';
      } else if (widget.vehicle.contains("Motocicleta") ||
          widget.vehicle.contains("Motorcycle")) {
        icon = 'assets/icons/motorbyke.svg';
      } else if (widget.vehicle.contains("Buses") ||
          widget.vehicle.contains("Sistema metro") ||
          widget.vehicle.contains("Public transport")) {
        icon = 'assets/icons/publicTransport.svg';
      } else {
        // Icono por defecto
        icon = 'assets/icons/vehicle.svg';
      }
    }
  }

  @override
  void initState() {
    super.initState();
    _getIcon();
  }

  @override
  Widget build(BuildContext context) {
    final Responsive responsive = Responsive.fromContext(context);

    return Padding(
      padding: EdgeInsets.all(responsive.wp(0.2)),
      child: Row(
        children: [
          SizedBox(width: responsive.wp(5)),
          Container(
            width: 50,
            height: 50,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.blue,
            ),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: SvgPicture.asset(
                icon!,
                color: Colors.white,
              ),
            ),
          ),
          SizedBox(width: responsive.wp(1)),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: widget.titul,
                fontSize: 2.2,
                textColor: const Color(0xFF0099FF),
              ),
              CustomText(
                text: widget.titul == 'Regular' ? widget.vehicle : "",
                fontSize: 1.6,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
          const Spacer(),
          Column(
            children: [
              CustomText(
                text: widget.points.toString(),
                fontSize: 2.5,
                textColor: Colors.black,
                isBold: true,
              ),
              CustomText(
                text: AppLocalizations.of(context)!.points,
                fontSize: 1.2,
                textColor: Colors.black,
              ),
            ],
          ),
          SizedBox(width: responsive.wp(5)),
        ],
      ),
    );
  }
}
