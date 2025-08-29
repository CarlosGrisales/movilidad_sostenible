import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:flutter/material.dart';
// ignore: depend_on_referenced_packages
import 'package:flutter_svg/flutter_svg.dart' show SvgPicture;
import 'package:appimotion_plus/config/l10n/app_localizations.dart';

/// Clase `RemoteWorkSchedule`.
///
/// Este widget representa un diseño personalizado para mostrar un horario de teletrabajo.
///
/// ### Características:
/// - Muestra un encabezado con información general del teletrabajo.
/// - Incluye un cuerpo personalizable para mostrar detalles adicionales.
/// - Proporciona un botón de acción con un ícono SVG.
///

class RemoteWorkSchedule extends StatefulWidget {
  final String textoUno;
  final String textoDos;
  final String totalHours;
  final VoidCallback? onPressed;
  final Widget body;
  final Widget header;

  const RemoteWorkSchedule({
    super.key,
    required this.textoUno,
    required this.textoDos,
    required this.totalHours,
    this.onPressed,
    this.header = const Text(""),
    this.body = const Text(""),
  });

  @override
  State<RemoteWorkSchedule> createState() => _RemoteWorkScheduleState();
}

class _RemoteWorkScheduleState extends State<RemoteWorkSchedule> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(40),
                color: Colors.white,
                border: Border.all(
                  color: Colors.blue,
                  width: 2.0,
                ),
              ),
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _buildTopSection(context),
                  const SizedBox(height: 10),
                  widget.header,
                  const SizedBox(height: 10),
                  widget.body,
                ],
              ),
            ),
            const SizedBox(height: 30),
            GestureDetector(
              onTap: widget.onPressed,
              key: const Key('remote_work_button'),
              child: Center(
                child: SvgPicture.asset(
                  'assets/icons/Solid_check_55.svg',
                  height: 80,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopSection(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.blue,
          ),
          child: Center(
            child: SvgPicture.asset(
              'assets/icons/Telecommuting.svg',
              width: 23,
              height: 22,
              colorFilter: const ColorFilter.mode(
                Colors.white,
                BlendMode.srcIn,
              ),
            ),
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              text: AppLocalizations.of(context)!.global_telecommuting_text,
              fontSize: 2.3,
              isBold: true,
              textColor: const Color(0xFF0099FF),
            ),
            CustomText(
              text: widget.totalHours,
              fontSize: 1.8,
              textColor: Colors.black87,
            ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              widget.textoUno,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              widget.textoDos,
              style: const TextStyle(
                fontSize: 10,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
