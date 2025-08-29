import 'package:appimotion_plus/ui/views/register/term_and_conditions_view.dart';
import 'package:appimotion_plus/ui/views/register/processing_personal_data.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/utils/responsive.dart';
import 'package:flutter/material.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';

/// Clase `AccountAndPrivacy`.
///
/// Este widget muestra una vista que permite al usuario acceder a las políticas de privacidad y términos y condiciones.
/// Proporciona enlaces para navegar a las secciones de procesamiento de datos personales y términos y condiciones.
///
/// ### Características:
/// - Muestra un encabezado con el título "Política de Privacidad".
/// - Incluye opciones para navegar a:
///   - Procesamiento de datos personales.
///   - Términos y condiciones.
/// - Diseño responsivo para adaptarse a diferentes tamaños de pantalla.
///
/// ### Métodos principales:
/// - **`build`**: Construye la interfaz de usuario con un encabezado y opciones de navegación.
///
/// ### Parámetros:
/// - Este widget no recibe parámetros adicionales.
class AccountAndPrivacy extends StatefulWidget {
  /// Constructor de la clase `AccountAndPrivacy`.
  const AccountAndPrivacy({
    Key? key,
  }) : super(key: key);

  @override
  State<AccountAndPrivacy> createState() => AccountAndPrivacyState();
}

class AccountAndPrivacyState extends State<AccountAndPrivacy> {
  @override
  Widget build(BuildContext context) {
    final Responsive responsive = Responsive.fromContext(context);
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.only(top: responsive.wp(15)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () async {
                      Navigator.of(context).pop(true);
                    },
                    icon: const Icon(
                      Icons.arrow_back,
                      color: Color(0xFF003087),
                    ),
                  ),
                  CustomText(
                    text: AppLocalizations.of(context)!.privacypolicy,
                    fontSize: 2.7,
                    isBold: true,
                    textColor: const Color(0xFF003087),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(width: responsive.wp(5)),
                ],
              ),
            ),
            SizedBox(height: responsive.wp(12)),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const ProcessingPersonalData()),
                );
              },
              child: ListTile(
                title: CustomText(
                  text: AppLocalizations.of(context)!.processingofdata,
                  fontSize: responsive.wp(0.40),
                  textColor: const Color(0xFF003087),
                  textAlign: TextAlign.start,
                ),
                trailing: const Icon(
                  Icons.arrow_forward_ios,
                  color: Color(0xFF003087),
                ),
              ),
            ),
            const Divider(
              color: Colors.grey,
            ),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const TermAndConditions()),
                );
              },
              child: ListTile(
                title: CustomText(
                  text: AppLocalizations.of(context)!.termsandconditions,
                  fontSize: responsive.wp(0.40),
                  textColor: const Color(0xFF003087),
                  textAlign: TextAlign.start,
                ),
                trailing: const Icon(
                  Icons.arrow_forward_ios,
                  color: Color(0xFF003087),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
