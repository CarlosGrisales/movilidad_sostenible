import 'package:flutter/material.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_svg/flutter_svg.dart' show SvgPicture;
import 'package:appimotion_plus/config/l10n/app_localizations.dart';

/// Clase `GradientContainer`.
///
/// Este widget muestra un contenedor con un diseño de gradiente y detalles relacionados con distancia, combustible y emisiones generadas.
///
/// ### Características:
/// - Muestra información como distancia recorrida, combustible utilizado y emisiones generadas.
/// - Incluye líneas de gradiente para representar visualmente los datos.
/// - Utiliza íconos y texto estilizado para una mejor presentación.
///

class GradientContainer extends StatelessWidget {
  final double height;
  final double width;

  const GradientContainer({
    super.key,
    required this.height,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Column(
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on,
                        color: Colors.blue,
                        size: 12,
                      ),
                      CustomText(
                          text: AppLocalizations.of(context)!.distance,
                          fontSize: 1.6,
                          isBold: true,
                          textColor: Colors.black)
                    ],
                  ),
                  const CustomText(
                      text: "0 km", fontSize: 1.2, textColor: Colors.black)
                ],
              ),
              Column(
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on,
                        color: Colors.blue,
                        size: 12,
                      ),
                      CustomText(
                          text: AppLocalizations.of(context)!.fuel,
                          fontSize: 1.6,
                          isBold: true,
                          textColor: Colors.black)
                    ],
                  ),
                  //ajustar variable por la correcta
                  const CustomText(
                      text: "0 l", fontSize: 1.2, textColor: Colors.black)
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              SvgPicture.asset(
                'assets/icons/Line.svg', // Ruta del archivo SVG
                colorFilter: const ColorFilter.mode(
                  Color.fromARGB(255, 254, 80, 0),
                  BlendMode.srcIn,
                ),
                height: 15, // Color del icono
              ),
              const SizedBox(width: 5), // Espacio entre el icono y el texto
              Text(
                AppLocalizations.of(context)!.emissionsGenerated,
                style: GoogleFonts.nunito(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: const Color.fromARGB(255, 254, 80, 0),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              const SizedBox(width: 10),
              SizedBox(
                width: 45,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: TextSpan(
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Color.fromARGB(57, 56, 56, 1),
                        ),
                        children: [
                          const TextSpan(text: "No"), // Texto "No"
                          WidgetSpan(
                            child: Transform.translate(
                              offset: const Offset(
                                  0, 2), // Ajuste de posición de la x
                              child: const Text(
                                "x",
                                // ignore: deprecated_member_use
                                textScaleFactor: 1.5, // Escala de la x
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 8, // Tamaño de la x
                                  color: Color.fromARGB(
                                      57, 56, 56, 1), // Color de la x
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 15),
                    RichText(
                      text: TextSpan(
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Color.fromARGB(57, 56, 56, 1),
                        ),
                        children: [
                          const TextSpan(text: "PM"),
                          WidgetSpan(
                            child: Transform.translate(
                              offset: const Offset(0, 2),
                              child: const Text(
                                "2.5",
                                // ignore: deprecated_member_use
                                textScaleFactor: 1.5, // Escala de la x
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 8, // Tamaño de la x
                                  color: Color.fromARGB(
                                      57, 56, 56, 1), // Color de la x
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 15),
                    RichText(
                      text: TextSpan(
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Color.fromARGB(57, 56, 56, 1),
                        ),
                        children: [
                          const TextSpan(text: "CO"),
                          WidgetSpan(
                            child: Transform.translate(
                              offset: const Offset(0, 2),
                              child: const Text(
                                "2",
                                // ignore: deprecated_member_use
                                textScaleFactor: 1.5,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 8,
                                  color: Color.fromARGB(57, 56, 56, 1),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              //SizedBox(width: 10),
              Column(
                children: [
                  GradientLine(
                    height: height,
                    width: width,
                    colors: const [
                      Color.fromRGBO(160, 255, 0, 1),
                      Color.fromRGBO(255, 153, 0, 1),
                      Color.fromRGBO(255, 0, 0, 1),
                    ],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  const SizedBox(height: 30), // Espaciado entre líneas
                  GradientLine(
                    height: height,
                    width: width,
                    colors: const [
                      Color.fromRGBO(160, 255, 0, 1),
                      Color.fromRGBO(255, 153, 0, 1),
                      Color.fromRGBO(255, 0, 0, 1),
                    ],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  const SizedBox(height: 30), // Espaciado entre líneas
                  GradientLine(
                    height: height,
                    width: width,
                    colors: const [
                      Color.fromRGBO(160, 255, 0, 1),
                      Color.fromRGBO(255, 153, 0, 1),
                      Color.fromRGBO(255, 0, 0, 1),
                    ],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                ],
              ),
              const SizedBox(
                width: 50,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: "0 g",
                      fontSize: 1.6,
                      isBold: true,
                      textColor: Color.fromARGB(57, 56, 56, 1),
                    ),
                    SizedBox(height: 15),
                    CustomText(
                      text: "0 g",
                      fontSize: 1.6,
                      isBold: true,
                      textColor: Color.fromARGB(57, 56, 56, 1),
                    ),
                    SizedBox(height: 15),
                    CustomText(
                      text: "0 g",
                      fontSize: 1.6,
                      isBold: true,
                      textColor: Color.fromARGB(57, 56, 56, 1),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Clase `GradientLine`.
///
/// Este widget representa una línea con un gradiente de colores.
///

class GradientLine extends StatelessWidget {
  final double height;
  final double width;
  final List<Color> colors;
  final AlignmentGeometry begin;
  final AlignmentGeometry end;

  const GradientLine({
    super.key,
    required this.height,
    required this.width,
    required this.colors,
    required this.begin,
    required this.end,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: colors,
          begin: begin,
          end: end,
        ),
      ),
    );
  }
}
