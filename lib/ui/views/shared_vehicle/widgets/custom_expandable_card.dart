import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/utils/helpers/hours_Centralizations.dart';
import 'package:appimotion_plus/utils/responsive.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';

/// Clase `ExpandableCard`.
///
/// Este widget muestra una tarjeta expandible que contiene información detallada sobre un viaje.
///
/// ### Características:
/// - Muestra información básica del viaje en su estado colapsado.
/// - Al expandirse, muestra detalles adicionales como puntos de inicio y destino, distancia, consumo de combustible y emisiones generadas.
/// - Diseño responsivo y adaptable.
/// - Incluye íconos personalizados y texto estilizado.
///
/// ### Parámetros:
/// - **`tripDuration`**: Duración del viaje en minutos.
/// - **`startAdrees`**: Dirección de inicio del viaje.
/// - **`endTAdrees`**: Dirección de destino del viaje.
/// - **`starTrip`**: Hora de inicio del viaje.
/// - **`endTrip`**: Hora de finalización del viaje.
/// - **`vehicle`**: Información del vehículo utilizado.
/// - **`point`**: Puntos obtenidos en el viaje.
/// - **`distanc`**: Distancia recorrida en el viaje.
/// - **`oil`**: Consumo de combustible.
/// - **`nox`**: Emisiones de NOx generadas.
/// - **`pm2`**: Emisiones de PM2.5 generadas.
/// - **`co2`**: Emisiones de CO2 generadas.
///
/// ### Ejemplo de uso:
/// ```dart
/// ExpandableCard(
///   tripDuration: "30",
///   startAdrees: "Calle 123",
///   endTAdrees: "Avenida 456",
///   starTrip: "08:00 AM",
///   endTrip: "08:30 AM",
///   vehicle: "Toyota Corolla",
///   point: "50",
///   distanc: "15 km",
///   oil: "2 L",
///   nox: "0.5 g",
///   pm2: "0.2 g",
///   co2: "1.5 kg",
/// )
/// ```
class ExpandableCard extends StatefulWidget {
  /// Duración del viaje en minutos.
  final String tripDuration;

  /// Dirección de inicio del viaje.
  final String startAdrees;

  /// Dirección de destino del viaje.
  final String endTAdrees;

  /// Hora de inicio del viaje.
  final String starTrip;

  /// Hora de finalización del viaje.
  final String endTrip;

  /// Información del vehículo utilizado.
  final String vehicle;

  /// Puntos obtenidos en el viaje.
  final String point;

  /// Distancia recorrida en el viaje.
  final String distanc;

  /// Consumo de combustible.
  final String oil;

  /// Emisiones de NOx generadas.
  final String nox;

  /// Emisiones de PM2.5 generadas.
  final String pm2;

  /// Emisiones de CO2 generadas.
  final String co2;

  /// Constructor de la clase `ExpandableCard`.
  const ExpandableCard(
      {Key? key,
      required this.tripDuration,
      required this.startAdrees,
      required this.endTAdrees,
      required this.vehicle,
      required this.starTrip,
      required this.endTrip,
      required this.point,
      required this.distanc,
      required this.oil,
      required this.nox,
      required this.pm2,
      required this.co2})
      : super(key: key);

  @override
  _ExpandableCardState createState() => _ExpandableCardState();
}

class _ExpandableCardState extends State<ExpandableCard> {
  bool _isExpanded = false;

  Widget _buildDetailItem(
    String adrres,
    Color fontColor,
    String time,
    String title,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: <Widget>[
          Icon(
            Icons.location_on,
            color: fontColor,
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                CustomText(
                  text: title,
                  fontSize: 1.5,
                  textAlign: TextAlign.start,
                  textColor: const Color.fromARGB(255, 0, 0, 0),
                ),
                CustomText(
                  text:
                      'Hora: ${HoursCentralization.convertTimeTo12Hours(time)}',
                  fontSize: 1.5,
                  textAlign: TextAlign.start,
                  textColor: Colors.grey[600],
                )
              ],
            ),
          ),
          const SizedBox(width: 2.5),
          Flexible(
            child: CustomText(
              text: adrres,
              fontSize: 1.5,
              textAlign: TextAlign.start,
              textColor: const Color.fromARGB(255, 0, 0, 0),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Responsive responsive = Responsive.fromContext(context);
    return Card(
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: Colors.blue, width: 1),
        borderRadius: BorderRadius.circular(45),
      ),
      elevation: 6,
      child: Container(
        alignment: Alignment.center,
        width: 260,
        height: _isExpanded ? responsive.hp(48) : responsive.hp(35),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.blue, width: 1),
          borderRadius: BorderRadius.circular(45),
        ),
        child: GestureDetector(
          onTap: () {
            setState(() {
              _isExpanded = !_isExpanded;
            });
          },
          child: Container(
            margin: const EdgeInsets.all(8.0),
            padding: const EdgeInsets.all(8.0),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 255, 255, 255),
              borderRadius: BorderRadius.circular(10.0),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 9.0),
                if (!_isExpanded) ...[
                  ListTile(
                      leading: CircleAvatar(
                        backgroundColor:
                            const Color.fromARGB(255, 35, 167, 255),
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 5),
                          child: SvgPicture.asset(
                            'assets/icons/vehicle.svg',
                            color: Colors.white,
                            width: responsive.wp(5),
                          ),
                        ),
                      ),
                      title: CustomText(
                        text: widget.vehicle,
                        fontSize: 2.2,
                        textAlign: TextAlign.start,
                        textColor: Colors.blue,
                      ),
                      subtitle: CustomText(
                        text:
                            "${widget.tripDuration} ${AppLocalizations.of(context)!.minutes}",
                        fontSize: 1.5,
                        textAlign: TextAlign.start,
                        textColor: const Color.fromARGB(255, 0, 0, 0),
                      ),
                      trailing: Column(
                        children: [
                          CustomText(
                            text: "+${widget.point}",
                            fontSize: 2.5,
                            textAlign: TextAlign.start,
                            textColor: const Color.fromARGB(255, 0, 0, 0),
                          ),
                          CustomText(
                            text: AppLocalizations.of(context)!.points,
                            fontSize: 1.5,
                            textAlign: TextAlign.start,
                            textColor: const Color.fromARGB(255, 0, 0, 0),
                          ),
                        ],
                      )),
                  _buildDetailItem(
                      widget.startAdrees,
                      Colors.green,
                      widget.starTrip,
                      AppLocalizations.of(context)!.startingPoint),
                  SizedBox(
                    height: responsive.hp(1),
                  ),
                  _buildDetailItem(
                      widget.endTAdrees,
                      const Color.fromARGB(255, 255, 106, 0),
                      widget.endTrip,
                      AppLocalizations.of(context)!.destination),
                  SizedBox(
                    height: responsive.wp(2),
                  ),
                  CustomText(
                    text:
                        '${AppLocalizations.of(context)!.indicatorsofmyjourney}  >>>',
                    fontSize: 1.5,
                    textAlign: TextAlign.center,
                    textColor: Color.fromARGB(255, 255, 106, 0),
                  ),
                ] else ...[
                  ListTile(
                      leading: CircleAvatar(
                        backgroundColor:
                            const Color.fromARGB(255, 35, 167, 255),
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 5),
                          child: SvgPicture.asset(
                            'assets/icons/vehicle.svg',
                            color: Colors.white,
                            width: responsive.wp(5),
                          ),
                        ),
                      ),
                      title: CustomText(
                        text: widget.vehicle,
                        fontSize: 2.2,
                        textAlign: TextAlign.start,
                        textColor: Colors.blue,
                      ),
                      subtitle: CustomText(
                        text:
                            "${widget.tripDuration} ${AppLocalizations.of(context)!.minutes}",
                        fontSize: 1.5,
                        textAlign: TextAlign.start,
                        textColor: const Color.fromARGB(255, 0, 0, 0),
                      ),
                      trailing: Column(
                        children: [
                          CustomText(
                            text: "+${widget.point}",
                            fontSize: 2.5,
                            textAlign: TextAlign.start,
                            textColor: const Color.fromARGB(255, 0, 0, 0),
                          ),
                          CustomText(
                            text: AppLocalizations.of(context)!.points,
                            fontSize: 1.5,
                            textAlign: TextAlign.start,
                            textColor: const Color.fromARGB(255, 0, 0, 0),
                          ),
                        ],
                      )),
                  SizedBox(
                    height: responsive.wp(2),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      SizedBox(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              'assets/icons/Line_M.svg',
                              height: responsive.hp(3),
                              color: Colors.blue,
                            ),
                            Text(
                                '${AppLocalizations.of(context)!.distance} \n ${widget.distanc}'),
                          ],
                        ),
                      ),
                      SizedBox(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              'assets/icons/Line_L.svg',
                              height: responsive.hp(3),
                            ),
                            Text(
                                '${AppLocalizations.of(context)!.fuel} \n ${widget.oil}'),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(
                        'assets/icons/Line.svg', // Ruta del archivo SVG
                        color: const Color.fromARGB(255, 255, 106, 0),
                        height: 15, // Color del icono
                      ),
                      const SizedBox(width: 5),
                      CustomText(
                        text: AppLocalizations.of(context)!.emissionsGenerated,
                        fontSize: 2.0,
                        textAlign: TextAlign.start,
                        textColor: const Color.fromARGB(255, 255, 106, 0),
                      ), // Espacio entre el icono y el texto
                    ],
                  ),
                  const SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const CustomText(
                            text: 'NOx',
                            fontSize: 2.0,
                            isBold: true,
                            textAlign: TextAlign.start,
                            textColor: Color.fromARGB(255, 0, 0, 0),
                          ),
                          CustomText(
                            text: widget.nox,
                            fontSize: 1.5,
                            textAlign: TextAlign.start,
                            textColor: const Color.fromARGB(255, 0, 0, 0),
                          ),
                        ],
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          RichText(
                            text: TextSpan(
                              style: GoogleFonts.nunito(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: Colors.black87,
                              ),
                              children: const [
                                TextSpan(
                                  text: 'PM',
                                ),
                                TextSpan(
                                  text: '2.5',
                                  style: TextStyle(
                                      fontSize:
                                          12), // Tamaño de fuente más pequeño para el '2'
                                ),
                              ],
                            ),
                          ),
                          CustomText(
                            text: widget.pm2,
                            fontSize: 1.5,
                            textAlign: TextAlign.start,
                            textColor: const Color.fromARGB(255, 0, 0, 0),
                          ),
                        ],
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          RichText(
                            text: TextSpan(
                              style: GoogleFonts.nunito(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: Colors.black87,
                              ),
                              children: const [
                                TextSpan(
                                  text: 'CO',
                                ),
                                TextSpan(
                                  text: '2',
                                  style: TextStyle(
                                      fontSize:
                                          12), // Tamaño de fuente más pequeño para el '2'
                                ),
                              ],
                            ),
                          ),
                          CustomText(
                            text: widget.co2,
                            fontSize: 1.5,
                            textAlign: TextAlign.start,
                            textColor: const Color.fromARGB(255, 0, 0, 0),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(
                    height: responsive.wp(5),
                  ),
                  CustomText(
                    text:
                        '${AppLocalizations.of(context)!.indicatorsofmyjourney}  <<<',
                    fontSize: 1.5,
                    textAlign: TextAlign.center,
                    textColor: const Color.fromARGB(255, 255, 106, 0),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
