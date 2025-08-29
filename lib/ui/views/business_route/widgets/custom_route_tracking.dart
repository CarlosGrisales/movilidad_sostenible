import 'package:appimotion_plus/models/routes/bussines_route.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/ui/views/telecommuting/widgets/custom_modifiable_svg.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart' show SvgPicture;

/// Clase `CustomRouteTracking`.
///
/// Este widget personalizado representa un seguimiento de ruta con puntos de parada y estados.
/// Es útil para mostrar información estructurada sobre las ubicaciones y el progreso de una ruta.
///
/// ### Características:
/// - Muestra las ubicaciones relevantes (`pointsLocation`) al inicio y al final de la ruta.
/// - Incluye puntos intermedios (`dataList`) con estados como "Completado", "Pendiente" o "Finalizado".
/// - Utiliza divisores personalizados (`DottedLinePainter`) para separar los puntos de la ruta.
/// - Admite personalización de colores según el estado de cada punto.
///
/// ### Parámetros:
/// - **`dataList`**: Lista de puntos intermedios de la ruta (opcional).
/// - **`pointsLocation`**: Lista de ubicaciones relevantes al inicio y al final de la ruta (obligatorio).
/// - **`timeForTravel`**: Lista de tiempos estimados para el viaje (opcional).
class CustomRouteTracking extends StatefulWidget {
  /// Lista de puntos intermedios de la ruta.
  final List<LocationsPointsStopsRoute>? dataList;

  /// Lista de ubicaciones relevantes al inicio y al final de la ruta.
  final List<RelevantLocation> pointsLocation;

  /// Lista de tiempos estimados para el viaje.
  final List<String>? timeForTravel;

  /// Constructor de la clase `CustomRouteTracking`.
  ///
  /// ### Parámetros:
  /// - **`dataList`**: Lista de puntos intermedios (opcional).
  /// - **`pointsLocation`**: Lista de ubicaciones relevantes (obligatorio).
  /// - **`timeForTravel`**: Lista de tiempos estimados (opcional).
  const CustomRouteTracking({
    Key? key,
    required this.pointsLocation,
    this.dataList,
    this.timeForTravel,
  }) : super(key: key);

  @override
  State<CustomRouteTracking> createState() => _CustomRouteTrackingState();
}

class _CustomRouteTrackingState extends State<CustomRouteTracking> {
  @override
  Widget build(BuildContext context) {
    // Crear la lista combinada
    List<Widget> combinedList = [
      _buildLocationTile(widget.pointsLocation.first.address), // Primer punto
      if (widget.dataList != null && widget.dataList!.isNotEmpty) ...[
        _buildDivider(), // Divider entre el primer punto y los intermedios
        for (int i = 0; i < widget.dataList!.length; i++) ...[
          _buildRouteTile(widget.dataList![i].pointName, 'Completado'),
          if (i < widget.dataList!.length - 1)
            _buildDivider(), // Divider entre puntos intermedios
        ],
        _buildDivider(), // Divider entre el último intermedio y el último punto
      ],
      _buildLocationTile(widget.pointsLocation.last.address), // Último punto
      const SizedBox(height: 20),
    ];

    return Padding(
      padding: const EdgeInsets.only(left: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.max,
        children: combinedList,
      ),
    );
  }

  /// Construye un widget para mostrar una ubicación relevante.
  Widget _buildLocationTile(String address) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 2, top: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.max,
        children: [
          const SizedBox(width: 15),
          SizedBox(
            width: 15,
            height: 15,
            child: SvgPicture.asset(
              "assets/icons/bussinesRoute.svg",
              color: const Color(0xFF003087),
              fit: BoxFit.fill,
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            flex: 1,
            child: CustomText(
              text: address,
              fontSize: 1.7,
              textColor: Colors.blue,
            ),
          ),
        ],
      ),
    );
  }

  /// Construye un widget para mostrar un punto intermedio de la ruta.
  Widget _buildRouteTile(String pointName, String status) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 2, top: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(width: 15),
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: getColor(status),
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            flex: 1,
            child: CustomText(
              text: pointName,
              fontSize: 1.7,
              textColor: Colors.blue,
            ),
          ),
        ],
      ),
    );
  }

  /// Construye un divisor personalizado entre los puntos de la ruta.
  Widget _buildDivider({double height = 15}) {
    return Padding(
      padding: const EdgeInsets.only(left: 23),
      child: SizedBox(
        height: height,
        width: 2,
        child: CustomPaint(
          painter: DottedLinePainter(),
        ),
      ),
    );
  }

  /// Devuelve el color correspondiente según el estado del punto.
  Color getColor(String status) {
    switch (status) {
      case 'Completado':
        return Colors.green;
      case 'Pendiente':
        return Colors.blue;
      case 'Finalizado':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }
}
