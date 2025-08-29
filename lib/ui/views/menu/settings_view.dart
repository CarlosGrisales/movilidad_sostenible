import 'package:appimotion_plus/main.dart';
import 'package:appimotion_plus/ui/views/menu/delete_account.dart';
import 'package:appimotion_plus/ui/views/menu/recentlocations.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/utils/responsive.dart';
import 'package:flutter/material.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Clase `SettingsView`.
///
/// Este widget muestra una vista de configuración que permite al usuario acceder a diferentes opciones, como ubicaciones recientes, configuración de idioma y eliminación de cuenta.
///
/// ### Características:
/// - Navega a la vista de ubicaciones recientes.
/// - Muestra un diálogo para cambiar el idioma de la aplicación.
/// - Navega a la vista de eliminación de cuenta.
/// - Diseño responsivo para adaptarse a diferentes tamaños de pantalla.
///
/// ### Métodos principales:
/// - **`build`**: Construye la interfaz de usuario con las opciones de configuración.
/// - **`showLanguageDialog`**: Muestra un diálogo para seleccionar el idioma de la aplicación.
///
/// ### Parámetros:
/// - Este widget no recibe parámetros adicionales.
class SettingsView extends StatefulWidget {
  /// Constructor de la clase `SettingsView`.
  const SettingsView({
    Key? key,
  }) : super(key: key);

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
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
                    text: AppLocalizations.of(context)!.settings,
                    fontSize: 2.7,
                    isBold: true,
                    textColor: const Color(0xFF003087),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(width: responsive.wp(12)),
                ],
              ),
            ),
            SizedBox(height: responsive.wp(12)),
            //ubicaciones recientes
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const Recentlocations()),
                );
              },
              child: ListTile(
                title: CustomText(
                  text: AppLocalizations.of(context)!.recentlocations,
                  fontSize: responsive.wp(0.40),
                  textColor: const Color(0xFF003087),
                  textAlign: TextAlign.start,
                ),
                subtitle: CustomText(
                  text: AppLocalizations.of(context)!.checklocations,
                  fontSize: responsive.wp(0.30),
                  isBold: false,
                  textColor: Colors.grey,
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
            //configuracion de idioma
            GestureDetector(
              onTap: () {
                showLanguageDialog(context);
              },
              child: ListTile(
                title: CustomText(
                  text: AppLocalizations.of(context)!.languageoftheapp,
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
            //Eliminar cuenta
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const DeleteAccount()),
                );
              },
              child: ListTile(
                title: CustomText(
                  text: AppLocalizations.of(context)!.deleteaccount,
                  fontSize: responsive.wp(0.40),
                  textColor: const Color.fromRGBO(254, 80, 0, 1),
                  textAlign: TextAlign.start,
                ),
                trailing: const Icon(
                  Icons.arrow_forward_ios,
                  color: Color.fromRGBO(254, 80, 0, 1),
                ),
              ),
            ),
            const Divider(
              color: Colors.grey,
            ),
            ListTile(
              title: Text(
                AppLocalizations.of(context)!.ifyoudelete,
                style: TextStyle(
                  fontSize: responsive.wp(3),
                  color: Colors.grey,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void showLanguageDialog(BuildContext context) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  String? savedLanguage = prefs.getString('language');

  // Obtener el idioma del sistema
  String systemLanguage = WidgetsBinding.instance.window.locale.languageCode;

  await showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text(AppLocalizations.of(context)!.languageoftheapp),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text(AppLocalizations.of(context)!
                  .account_and_privacy_spanish_language),
              onTap: () {
                MyApp.of(context)?.changeLanguage(const Locale('es'));
                prefs.setString('language',
                    'es'); // Guardar el idioma seleccionado en la caché
                Navigator.pop(context);
              },
              trailing: savedLanguage == 'es'
                  ? const Icon(Icons.check)
                  : (systemLanguage == 'es' && savedLanguage == null)
                      ? const Icon(Icons.check)
                      : null, // Marcar el idioma si está guardado en la caché o es el del sistema y no hay ningún idioma en la caché
            ),
            ListTile(
              title: Text(AppLocalizations.of(context)!
                  .account_and_privacy_english_language),
              onTap: () {
                MyApp.of(context)?.changeLanguage(const Locale('en'));
                prefs.setString('language',
                    'en'); // Guardar el idioma seleccionado en la caché
                Navigator.pop(context);
              },
              trailing: savedLanguage == 'en'
                  ? const Icon(Icons.check)
                  : (systemLanguage == 'en' && savedLanguage == null)
                      ? const Icon(Icons.check)
                      : null, // Marcar el idioma si está guardado en la caché o es el del sistema y no hay ningún idioma en la caché
            ),
          ],
        ),
      );
    },
  );
}
