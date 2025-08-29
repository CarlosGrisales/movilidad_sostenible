import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:flutter/material.dart';
// ignore: depend_on_referenced_packages
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../utils/responsive.dart';

/// Clase `ModifiableSVGWidget`.
///
/// Este widget muestra un diseño personalizado con íconos SVG, texto y líneas punteadas.
///
/// ### Características:
/// - Muestra dos íconos SVG con colores personalizados.
/// - Incluye texto estilizado y opcionalmente fechas requeridas.
/// - Representa una línea punteada vertical entre dos puntos.
///
///
class ModifiableSVGWidget extends StatelessWidget {
  final String svgPath1;
  final String svgPath2;
  final String text1;
  final String text2;
  final String? text3;
  final String? text4;
  final bool isRequiredDates;

  const ModifiableSVGWidget({
    super.key,
    required this.svgPath1,
    required this.svgPath2,
    required this.text1,
    required this.text2,
    required this.isRequiredDates,
    this.text3,
    this.text4,
  });

  @override
  Widget build(BuildContext context) {
    final Responsive responsive = Responsive.fromContext(context);
    return Center(
      child: Row(
        mainAxisAlignment:
            MainAxisAlignment.center, // Centra el contenido horizontalmente
        children: [
          Column(
            children: [
              SizedBox(
                width: 15,
                height: 15,
                child: SvgPicture.asset(svgPath1, color: Colors.blue),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: 15,
                height: 15,
                child: SvgPicture.asset(svgPath2, color: Colors.blue),
              ),
            ],
          ),
          SizedBox(width: responsive.wp(1)),
          Column(
            children: [
              const CircleAvatar(
                backgroundColor: Colors.green,
                radius: 5,
              ),
              CustomPaint(
                size: const Size(1, 20),
                painter: DottedLinePainter(),
              ),
              const CircleAvatar(
                backgroundColor: Colors.red,
                radius: 5,
              ),
            ],
          ),
          //SizedBox(width: responsive.wp(1)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: text1,
                  isBold: true,
                  fontSize: 1.2,
                  textAlign: TextAlign.right,
                ),
                SizedBox(height: responsive.wp(2)),
                CustomText(
                  text: text2,
                  isBold: true,
                  fontSize: 1.2,
                  textAlign: TextAlign.right,
                ),
              ],
            ),
          ),
          const Spacer(),
          Visibility(
              visible: isRequiredDates,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    text3 ?? '',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                  SizedBox(height: responsive.wp(2)),
                  Text(
                    text4 ?? '',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                ],
              ))
        ],
      ),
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
