import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/utils/responsive.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart' show SvgPicture;
import 'package:google_fonts/google_fonts.dart';

/// Clase `CustomDetailsTravelHistory`.
///
/// Este widget representa un diseño detallado para mostrar información de un historial de viaje.
/// Incluye datos como direcciones, horarios, distancia, consumo de combustible y emisiones generadas.
///
/// ### Características:
/// - Muestra información del historial de viaje, como direcciones de inicio y fin, horarios, distancia y consumo.
/// - Incluye un indicador visual del estado del viaje (activo o finalizado).
/// - Presenta datos de emisiones generadas (NOx, PM2.5, CO2).
/// - Utiliza un diseño limpio y estilizado con filas y columnas.
///
/// ### Parámetros:
/// - **`fuel`**: Cantidad de combustible consumido en litros (obligatorio).
/// - **`kilometres`**: Distancia recorrida en kilómetros (obligatorio).
/// - **`direccion1`**: Dirección de inicio del viaje (obligatorio).
/// - **`direccion2`**: Dirección de fin del viaje (obligatorio).
/// - **`hora1`**: Hora de inicio del viaje (obligatorio).
/// - **`hora2`**: Hora de fin del viaje (obligatorio).
/// - **`nox`**: Emisiones de NOx generadas en gramos (obligatorio).
/// - **`pm25`**: Emisiones de PM2.5 generadas en gramos (obligatorio).
/// - **`co2`**: Emisiones de CO2 generadas en gramos (obligatorio).
/// - **`estado`**: Estado del viaje (activo o finalizado) (obligatorio).
class CustomDetailsTravelHistory extends StatelessWidget {
  /// Cantidad de combustible consumido en litros.
  final double fuel;

  /// Distancia recorrida en kilómetros.
  final double kilometres;

  /// Dirección de inicio del viaje.
  final String direccion1;

  /// Dirección de fin del viaje.
  final String direccion2;

  /// Hora de inicio del viaje.
  final String hora1;

  /// Hora de fin del viaje.
  final String hora2;

  /// Emisiones de NOx generadas en gramos.
  final double nox;

  /// Emisiones de PM2.5 generadas en gramos.
  final double pm25;

  /// Emisiones de CO2 generadas en gramos.
  final double co2;

  /// Estado del viaje (activo o finalizado).
  final bool estado;

  /// Constructor de la clase `CustomDetailsTravelHistory`.
  ///
  /// ### Parámetros:
  /// - **`fuel`**: Cantidad de combustible consumido en litros (obligatorio).
  /// - **`kilometres`**: Distancia recorrida en kilómetros (obligatorio).
  /// - **`direccion1`**: Dirección de inicio del viaje (obligatorio).
  /// - **`direccion2`**: Dirección de fin del viaje (obligatorio).
  /// - **`hora1`**: Hora de inicio del viaje (obligatorio).
  /// - **`hora2`**: Hora de fin del viaje (obligatorio).
  /// - **`nox`**: Emisiones de NOx generadas en gramos (obligatorio).
  /// - **`pm25`**: Emisiones de PM2.5 generadas en gramos (obligatorio).
  /// - **`co2`**: Emisiones de CO2 generadas en gramos (obligatorio).
  /// - **`estado`**: Estado del viaje (activo o finalizado) (obligatorio).
  const CustomDetailsTravelHistory({
    super.key,
    required this.fuel,
    required this.kilometres,
    required this.direccion1,
    required this.direccion2,
    required this.hora1,
    required this.hora2,
    required this.nox,
    required this.pm25,
    required this.co2,
    required this.estado,
  });

  @override
  Widget build(BuildContext context) {
    final Responsive responsive = Responsive.fromContext(context);
    String tipo = estado
        ? AppLocalizations.of(context)!.finished
        : AppLocalizations.of(context)!.active;
    Color color = estado
        ? const Color(0xFF003087)
        : const Color.fromRGBO(184, 223, 91, 1);
    Color textColor = estado ? Colors.white : Colors.black;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const Spacer(),
            //const SizedBox(width: 10),
            Column(
              children: [
                const CircleAvatar(
                  backgroundColor: Colors.green,
                  radius: 7,
                ),
                CustomPaint(
                  size: const Size(1, 45),
                  painter: DottedLinePainter(),
                ),
                const CircleAvatar(
                  backgroundColor: Colors.red,
                  radius: 7,
                ),
              ],
            ),
            SizedBox(width: responsive.wp(2)),
            SizedBox(
              width: responsive.wp(75),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: AppLocalizations.of(context)!
                                .startatyourlocation,
                            fontSize: 1.5,
                            isBold: true,
                            textColor: Colors.black,
                            textAlign: TextAlign.center,
                          ),
                          CustomText(
                            text: direccion1,
                            fontSize: 1.0,
                            isBold: true,
                            textColor: Colors.black,
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                      const Spacer(),
                      CustomText(
                        text: hora1,
                        fontSize: 1.5,
                        isBold: true,
                        textColor: Colors.blue,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                  SizedBox(height: responsive.wp(4)),
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: AppLocalizations.of(context)!.endInLocation,
                            fontSize: 1.5,
                            isBold: true,
                            textColor: Colors.black,
                            textAlign: TextAlign.center,
                          ),
                          CustomText(
                            text: direccion2,
                            fontSize: 1.0,
                            isBold: true,
                            textColor: Colors.black,
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                      const Spacer(),
                      CustomText(
                        text: hora2,
                        fontSize: 1.5,
                        isBold: true,
                        textColor: Colors.blue,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Spacer(),
          ],
        ),
        SizedBox(height: responsive.wp(4)),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            SizedBox(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    'assets/icons/Line_M.svg',
                    height: responsive.hp(3),
                    color: Colors.blue,
                  ),
                  SizedBox(width: responsive.wp(2)),
                  Text(
                    '${AppLocalizations.of(context)!.distance} \n  ${kilometres.toStringAsFixed(3)}Km',
                    style: GoogleFonts.nunito(
                        fontSize: responsive.hp(1.6),
                        fontWeight: FontWeight.w500,
                        color: Colors.black),
                  ),
                ],
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(15.0),
              ),
              padding: const EdgeInsets.all(8.0),
              child: CustomText(
                text: tipo,
                fontSize: 1.0,
                textColor: textColor,
                isBold: true,
              ),
            ),
            // SizedBox(width: responsive.wp(10)),
            SizedBox(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    'assets/icons/Line_L.svg',
                    height: responsive.hp(3),
                  ),
                  SizedBox(width: responsive.wp(2)),
                  Text(
                    '${AppLocalizations.of(context)!.fuel} \n  ${fuel.toStringAsFixed(3)}L',
                    style: GoogleFonts.nunito(
                        fontSize: responsive.hp(1.6),
                        fontWeight: FontWeight.w500,
                        color: Colors.black),
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: responsive.wp(4)),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Column(children: [
              Row(
                children: [
                  SvgPicture.asset(
                    'assets/icons/Line.svg',
                    color: const Color.fromARGB(255, 254, 80, 0),
                    height: responsive.hp(2),
                  ),
                  SizedBox(width: responsive.wp(3)),
                  Text(
                    AppLocalizations.of(context)!.emissionsGenerated,
                    style: GoogleFonts.nunito(
                      fontSize: responsive.hp(2),
                      fontWeight: FontWeight.w700,
                      color: const Color.fromARGB(255, 254, 80, 0),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  SizedBox(
                    width: responsive.wp(15),
                    height: responsive.hp(7),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'NOx',
                          style: GoogleFonts.nunito(
                            fontSize: responsive.hp(1.6),
                            fontWeight: FontWeight.w700,
                            color: Colors.black87,
                          ),
                        ),
                        Text(
                          '${nox.toStringAsFixed(3)}g',
                          style: GoogleFonts.nunito(
                            fontSize: responsive.hp(1.6),
                            fontWeight: FontWeight.w700,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: responsive.wp(15)),
                  SizedBox(
                    width: responsive.wp(15),
                    height: responsive.hp(7),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        RichText(
                          text: TextSpan(
                            style: GoogleFonts.nunito(
                              fontSize: responsive.hp(1.6),
                              fontWeight: FontWeight.w700,
                              color: Colors.black87,
                            ),
                            children: [
                              const TextSpan(
                                text: 'PM',
                              ),
                              TextSpan(
                                text: '2.5',
                                style: TextStyle(fontSize: responsive.hp(1.6)),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          '${pm25.toStringAsFixed(3)}g',
                          style: GoogleFonts.nunito(
                            fontSize: responsive.hp(1.7),
                            fontWeight: FontWeight.w700,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: responsive.wp(15)),
                  SizedBox(
                    width: responsive.wp(19),
                    height: responsive.hp(7),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        RichText(
                          text: TextSpan(
                            style: GoogleFonts.nunito(
                              fontSize: responsive.hp(1.6),
                              fontWeight: FontWeight.w700,
                              color: Colors.black87,
                            ),
                            children: [
                              const TextSpan(
                                text: 'CO',
                              ),
                              TextSpan(
                                  text: '2',
                                  style: TextStyle(
                                    fontSize: responsive.hp(1.6),
                                  )),
                            ],
                          ),
                        ),
                        Text(
                          '${co2.toStringAsFixed(3)}g',
                          style: GoogleFonts.nunito(
                            fontSize: responsive.hp(1.6),
                            fontWeight: FontWeight.w700,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ])
          ],
        ),
      ],
    );
  }
}

class DottedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.blue
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    const double dashWidth = 1;
    const double dashSpace = 1;
    double startY = 0;
    while (startY < size.height) {
      canvas.drawLine(Offset(0, startY), Offset(0, startY + dashWidth), paint);
      startY += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
