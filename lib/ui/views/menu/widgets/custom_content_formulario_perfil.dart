import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:flutter/material.dart';

class ContentFormularioWidget extends StatelessWidget {
  final String title;
  final String subtitle;

  const ContentFormularioWidget({
    Key? key,
    required this.title,
    required this.subtitle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          text: title,
          fontSize: 1.4,
          textColor: Colors.grey,
        ),
        const SizedBox(height: 4),
        CustomText(
          text: subtitle,
          fontSize: 1.6,
          textColor: const Color(0xFF003087),
        ),
        const SizedBox(height: 2), // Espacio entre el subtítulo y la línea
        const Divider(
          color: Colors.black12, // Color de la línea
          thickness: 1, // Grosor de la línea
        ),
      ],
    );
  }
}
