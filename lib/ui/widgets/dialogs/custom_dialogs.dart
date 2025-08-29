import 'dart:io';

import 'package:app_settings/app_settings.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/config/routers/app_router.dart';
import 'package:appimotion_plus/ui/views/star_trip/navigation_bar_view.dart';
import 'package:appimotion_plus/ui/widgets/custom_dialog_button.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/utils/responsive.dart';
import 'package:flutter/material.dart';
import 'package:appimotion_plus/models/manegement/get_user_model.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

/// Clase `CustomDialogs`.
///
/// Esta clase proporciona métodos para mostrar diferentes tipos de diálogos personalizados en la aplicación.
class CustomDialogs {
  /// Contexto de la aplicación necesario para mostrar los diálogos.
  final BuildContext context;

  /// Constructor de la clase `CustomDialogs`.
  ///
  /// ### Parámetros:
  /// - **`context`**: Contexto de la aplicación.
  CustomDialogs({required this.context});

  /// Muestra un diálogo de error.
  ///
  /// ### Parámetros:
  /// - **`isForLocation`**: Indica si el error está relacionado con la ubicación (opcional).
  /// - **`title`**: Título del diálogo (opcional).
  /// - **`description`**: Descripción del error (opcional).
  /// - **`passenger`**: Indica si el usuario es un pasajero (por defecto es `false`).
  /// - **`getUser`**: Modelo del usuario para redirigir a otra vista (opcional).
  void errorAlert({
    bool? isForLocation,
    String? title,
    String? description,
    final bool passenger = false,
    GetUserModel? getUser,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        contentPadding: EdgeInsets.zero,
        content: SizedBox(
          height: 280,
          child: Padding(
            padding:
                const EdgeInsets.symmetric(vertical: 5.0, horizontal: 10.0),
            child: Center(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 20),
                    const Icon(
                      Icons.error_outline,
                      color: Colors.red,
                      size: 40,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      title ?? '',
                      style: const TextStyle(
                        fontSize: 17,
                        color: Color(0xFF003087),
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      description ?? '',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF003087),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Consumer(builder: (context, ref, child) {
                      return FilledButton(
                        onPressed: () async {
                          final customNavigator = CustomNavigator(context);
                          if (isForLocation ?? false) {
                            await AppSettings.openAppSettings(
                                type: AppSettingsType.location);
                            customNavigator.pop();
                            return;
                          }
                          if (getUser != null) {
                            customNavigator.pushNamedAndRemoveUntil(
                                NavigationBarView.routeName,
                                arguments: getUser);
                            return;
                          }
                          customNavigator.pop();
                        },
                        style: const ButtonStyle(
                          backgroundColor: WidgetStatePropertyAll<Color>(
                            Color(0xFF003087),
                          ),
                        ),
                        child: isForLocation == null
                            ? Text(AppLocalizations.of(context)!.ok)
                            : Text(AppLocalizations.of(context)!.openSettings),
                      );
                    })
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Muestra un diálogo de confirmación.
  ///
  /// ### Parámetros:
  /// - **`content`**: Contenido del mensaje de confirmación.
  /// - **`onFirstButtonPressed`**: Acción al presionar el primer botón.
  /// - **`onSecondButtonPressed`**: Acción al presionar el segundo botón (opcional).
  void confirmAlert({
    required String content,
    required VoidCallback onFirstButtonPressed,
    VoidCallback? onSecondButtonPressed,
  }) {
    final Responsive responsive = Responsive.fromContext(context);
    showDialog(
      barrierColor: const Color.fromRGBO(0, 38, 108, 0.6),
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: SizedBox(
            width: responsive.wp(72),
            height: responsive.hp(74),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(45),
                  ),
                  elevation: 6,
                  child: Container(
                    width: responsive.wp(80),
                    height: responsive.hp(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(
                          color: const Color.fromARGB(255, 35, 167, 255),
                          width: 1),
                      borderRadius: BorderRadius.circular(45),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: RichText(
                            textAlign: TextAlign.center,
                            text: TextSpan(
                              style: TextStyle(
                                  fontSize: responsive.hp(4),
                                  color: Colors.black),
                              children: [
                                TextSpan(
                                  text: content,
                                  style: GoogleFonts.nunito(
                                      fontWeight: FontWeight.w600,
                                      textStyle: Theme.of(context)
                                          .textTheme
                                          .headlineMedium,
                                      fontSize: responsive.hp(2.0),
                                      color: const Color(0xFF003087)),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
                CustomDialogButton(
                  onFirstButtonPressed: onFirstButtonPressed,
                  onSecondButtonPressed: onSecondButtonPressed,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// Muestra un diálogo de aprobación.
  ///
  /// ### Parámetros:
  /// - **`title`**: Título del diálogo (opcional).
  /// - **`description`**: Descripción del mensaje (opcional).
  /// - **`telecommuting`**: Indicador de teletrabajo (opcional).
  /// - **`onPressed`**: Acción al presionar el botón (opcional).
  void approvedAlert({
    String? title,
    String? description,
    String? telecommuting,
    VoidCallback? onPressed,
  }) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(45),
        ),
        contentPadding: const EdgeInsets.all(20),
        content: SizedBox(
          height: 220,
          width: MediaQuery.of(context).size.width * 0.7,
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(
                    'assets/icons/Check_Big.svg',
                    height: 50,
                  ),
                  const SizedBox(height: 10),
                  title != null && title.isNotEmpty
                      ? CustomText(
                          text: title,
                          fontSize: 2.0,
                          isBold: true,
                          textAlign: TextAlign.center,
                        )
                      : const SizedBox.shrink(),
                  const SizedBox(height: 10),
                  CustomText(
                    textAlign: TextAlign.center,
                    text: description ?? '',
                    fontSize: 1.6,
                  ),
                  const SizedBox(height: 20),
                  FilledButton(
                    onPressed: () {
                      if (onPressed != null) {
                        onPressed();
                        return;
                      }
                      if (telecommuting == '0') {
                        Navigator.of(context)
                          ..pop()
                          ..pop();
                      } else {
                        Navigator.pop(context);
                      }
                    },
                    style: const ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll<Color>(
                        Color(0xFF003087),
                      ),
                    ),
                    child: const Text('OK'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Muestra un diálogo de alerta de versión.
  ///
  /// ### Parámetros:
  /// - **`title`**: Título del diálogo (opcional).
  /// - **`description`**: Descripción del mensaje (opcional).
  void versionAlert({
    String? title,
    String? description,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        contentPadding: EdgeInsets.zero,
        content: SizedBox(
          height: 250,
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 20),
                  const Icon(
                    Icons.error_outline,
                    color: Colors.blue,
                    size: 40,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    title ?? '',
                    style: const TextStyle(fontSize: 20),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    description ?? '',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  FilledButton(
                    onPressed: () {
                      SystemNavigator.pop();
                      exit(0);
                    },
                    style: const ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll<Color>(
                        Color(0xFF003087),
                      ),
                    ),
                    child: Text(AppLocalizations.of(context)!.ok),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
