import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../widgets/custom_text_style.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';

/// Clase `SupportHomeView`.
///
/// Este widget representa la vista principal para acceder al soporte técnico.
///
/// ### Características:
/// - Permite contactar al soporte técnico mediante correo electrónico o WhatsApp.
/// - Muestra un mensaje introductorio.
/// - Incluye botones estilizados para cada opción de contacto.
///

class SupportHomeView extends StatelessWidget {
  const SupportHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: _buildAppBar(context),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _buildIntroText(context),
            SizedBox(height: size.height * 0.1),
            _buildEmailSupportButton(context),
            SizedBox(height: size.height * 0.04),
            _buildWhatsAppSupportButton(context),
            SizedBox(height: size.height * 0.08),
          ],
        ),
      ),
    );
  }

  /// Construye la barra de navegación superior.
  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      title: CustomText(
        text: AppLocalizations.of(context)!.technicalsupport,
        fontSize: 2.5,
        textAlign: TextAlign.center,
        isBold: true,
      ),
      centerTitle: true,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () => Navigator.pop(context),
      ),
      foregroundColor: const Color(0xFF003087),
    );
  }

  /// Construye el texto introductorio.
  Widget _buildIntroText(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: CustomText(
        text: AppLocalizations.of(context)!.support_home_view_any_problem_text,
        maxLines: 2,
        isBold: true,
        textAlign: TextAlign.center,
        fontSize: 2.3,
        textColor: const Color(0XFF0099FF),
      ),
    );
  }

  /// Construye el botón para soporte por correo electrónico.
  Widget _buildEmailSupportButton(BuildContext context) {
    return ButtonSoport(
      iconData: 'assets/icons/gmail-circle.svg',
      title: AppLocalizations.of(context)!.electronicmail,
      onPressed: () async {
        final emailUri = Uri.parse(
            'mailto:info@appimotion.com?subject=Soporte AppimotionPlus');
        await launchUrl(emailUri);
      },
    );
  }

  /// Construye el botón para soporte por WhatsApp.
  Widget _buildWhatsAppSupportButton(BuildContext context) {
    return ButtonSoport(
      iconData: 'assets/icons/whatsapp-circle.svg',
      title: 'Whatsapp',
      onPressed: () async {
        final Uri phone = Uri.parse(
            'whatsapp://send?phone=+573226748290&text=Soporte AppimotionPlus');
        await launchUrl(phone);
      },
    );
  }
}

/// Clase `ButtonSoport`.
///
/// Este widget representa un botón estilizado para opciones de soporte.
///
/// ### Características:
/// - Incluye un ícono y un texto.
/// - Permite ejecutar una acción al presionarlo.
///

class ButtonSoport extends StatelessWidget {
  /// Ruta del ícono que se muestra en el botón.
  final String iconData;

  /// Título del botón.
  final String title;

  /// Acción que se ejecuta al presionar el botón.
  final VoidCallback onPressed;

  /// Constructor de la clase `ButtonSoport`.
  const ButtonSoport({
    super.key,
    required this.iconData,
    required this.title,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
          shadowColor: Colors.black.withOpacity(0.5),
          elevation: 5,
          side: const BorderSide(color: Color(0XFF003087), width: 1.2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(50.0),
          ),
        ),
        child: Row(
          children: [
            SvgPicture.asset(
              iconData,
              fit: BoxFit.contain,
            ),
            SizedBox(width: size.width * 0.06),
            CustomText(
              text: title,
              fontSize: 2.2,
              isBold: true,
            ),
          ],
        ),
      ),
    );
  }
}
