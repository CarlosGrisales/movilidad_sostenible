import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/models/routes/bussines_route.dart';
import 'package:appimotion_plus/ui/views/business_route/widgets/custom_route_tracking.dart';
import 'package:flutter/material.dart';

/// Clase `customDetailsCardReservationDetails`.
///
/// Este widget personalizado representa una tarjeta de detalles de reserva con información adicional.
/// Es útil para mostrar puntos acumulados, tiempo aproximado de viaje y un seguimiento de la ruta.
///
/// ### Características:
/// - Muestra los puntos acumulados (`points`) con un estilo destacado.
/// - Incluye un seguimiento de la ruta con paradas y tiempos estimados (`CustomRouteTracking`).
/// - Admite la visualización de ubicaciones relevantes y tiempos de viaje.
///
/// ### Parámetros:
/// - **`approximateTime`**: Tiempo aproximado del viaje (opcional).
/// - **`points`**: Puntos acumulados que se mostrarán (obligatorio).
/// - **`dataList`**: Lista de datos de las paradas de la ruta (obligatorio).
/// - **`pointsLocation`**: Lista de ubicaciones relevantes de las paradas (opcional).
/// - **`timeForTravel`**: Lista de tiempos estimados para el viaje (opcional).
class CustomDetailsCardReservationDetails extends StatelessWidget {
  /// Tiempo aproximado del viaje.
  final String? approximateTime;

  /// Puntos acumulados que se mostrarán.
  final String points;

  /// Lista de datos de las paradas de la ruta.
  final List<LocationsPointsStopsRoute> dataList;

  /// Lista de ubicaciones relevantes de las paradas.
  final List<RelevantLocation>? pointsLocation;

  /// Lista de tiempos estimados para el viaje.
  final List<String>? timeForTravel;

  /// Constructor de la clase `CustomDetailsCardReservationDetails`.
  const CustomDetailsCardReservationDetails({
    super.key,
    this.approximateTime,
    required this.points,
    required this.dataList,
    this.pointsLocation,
    this.timeForTravel,
  });

  @override
  Widget build(BuildContext context) {
    // Verificar si las listas son nulas o están vacías
    final hasPointsLocation =
        pointsLocation != null && pointsLocation!.isNotEmpty;
    final hasTimeForTravel = timeForTravel != null && timeForTravel!.isNotEmpty;

    return SingleChildScrollView(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            mainAxisSize: MainAxisSize.max,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    '+ $points',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    AppLocalizations.of(context)!.global_points_text,
                    style: const TextStyle(
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
              const SizedBox(
                width: 30,
              )
            ],
          ),
          if (hasPointsLocation && hasTimeForTravel)
            CustomRouteTracking(
              dataList: dataList,
              pointsLocation: pointsLocation!,
              timeForTravel: timeForTravel!,
            )
          else
            const Text(
              'No data available for route tracking',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
        ],
      ),
    );
  }
}
