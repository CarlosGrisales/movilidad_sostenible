import 'package:appimotion_plus/ui/widgets/custom_icon_button_img.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/utils/responsive.dart';
import 'package:flutter/material.dart';

/// Clase `CustomCardNotification`.
///
/// Este widget representa una tarjeta de notificación personalizada.
///
/// ### Características:
/// - Muestra un título, contenido y estado de la notificación.
/// - Incluye un botón de acción con un ícono.
/// - Indica si la notificación está sin leer mediante un punto verde.
///

class CustomCardNotification extends StatefulWidget {
  final String titulo;
  final String content;
  final String status;
  final VoidCallback action;

  const CustomCardNotification(
      {Key? key,
      required this.titulo,
      required this.content,
      required this.status,
      required this.action})
      : super(key: key);

  @override
  _CustomCardNotificationState createState() => _CustomCardNotificationState();
}

class _CustomCardNotificationState extends State<CustomCardNotification> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final Responsive responsive = Responsive.fromContext(context);
    return Center(
      child: SizedBox(
        width: 400,
        height: responsive.wp(25),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Card(
              shape: RoundedRectangleBorder(
                side: const BorderSide(color: Colors.blue, width: 1),
                borderRadius: BorderRadius.circular(35),
              ),
              child: Container(
                width: 380,
                height: responsive.wp(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.blue, width: 1),
                  borderRadius: BorderRadius.circular(35),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(width: responsive.wp(5)),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomText(
                            text: widget.titulo,
                            fontSize: responsive.wp(0.5),
                            isBold: true,
                            textColor: const Color(0xFF003087),
                            textAlign: TextAlign.start,
                          ),
                          ListTile(
                            title: Text(
                              widget.content,
                              style: TextStyle(
                                fontSize: responsive.wp(2.5),
                                color: const Color(0xFF003087),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CustomIconButtonImg(
                          key: const Key('action_button'),
                          onPressed: widget.action,
                          svgPath: 'assets/icons/Go_small.svg',
                          iconColor: const Color.fromARGB(255, 254, 133, 78),
                          size: 45,
                        ),
                        SizedBox(height: responsive.wp(4)),
                        if (widget.status == 'Unread') ...[
                          Container(
                            width: 10,
                            height: 10,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.green, // Punto verde
                            ),
                          ),
                        ],
                      ],
                    ),
                    SizedBox(width: responsive.wp(4)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
