import 'dart:io';
import 'package:appimotion_plus/controllers/identity/authentication_entraid_controller.dart';
import 'package:appimotion_plus/ui/views/menu/perfil_view.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:appimotion_plus/controllers/controllers.dart';
import 'package:appimotion_plus/controllers/identity/authentication_with_microsoft.dart';
import 'package:appimotion_plus/ui/views/menu/ambassadors.dart';
import 'package:appimotion_plus/ui/views/menu/frequently_asked_questions.dart';
import 'package:appimotion_plus/ui/views/menu/my_requests.dart';
import 'package:appimotion_plus/ui/views/menu/pending_trips_view.dart';
import 'package:appimotion_plus/ui/views/menu/privacy_policies.dart';
import 'package:appimotion_plus/ui/views/menu/settings_view.dart';
import 'package:appimotion_plus/ui/views/menu/travel_history.dart';
import 'package:appimotion_plus/ui/views/menu/reservations_tab_bar.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:flutter/material.dart';

/// Clase `CustomDrawerMenu`.
///
/// Este widget representa un menú lateral personalizado (drawer) que permite la navegación a diferentes vistas de la aplicación.
/// Incluye opciones como perfil, reservas, solicitudes, viajes pendientes, embajadores, historial de viajes, preguntas frecuentes, políticas de privacidad, ajustes y cierre de sesión.
///
/// ### Características:
/// - Muestra información del usuario, como nombre y dependencia.
/// - Proporciona accesos directos a diferentes vistas de la aplicación.
/// - Incluye un botón para cerrar sesión.
/// - Diseño limpio y estilizado con opciones seleccionables.
///
/// ### Parámetros:
/// - **`navigatorKey`**: Clave global del navegador para manejar la navegación (obligatorio).
/// - **`getUser`**: Modelo de usuario que contiene la información del usuario (obligatorio).
/// - **`userName`**: Nombre del usuario (obligatorio).
/// - **`userDependency`**: Dependencia del usuario (obligatorio).
class CustomDrawerMenu extends ConsumerStatefulWidget {
  /// Clave global del navegador para manejar la navegación.
  final GlobalKey<NavigatorState> navigatorKey;

  /// Modelo de usuario que contiene la información del usuario.
  final GetUserModel getUser;

  /// Nombre del usuario.
  final String userName;

  /// Dependencia del usuario.
  final String userDependency;

  /// Constructor de la clase `CustomDrawerMenu`.
  ///
  /// ### Parámetros:
  /// - **`navigatorKey`**: Clave global del navegador (obligatorio).
  /// - **`getUser`**: Modelo de usuario (obligatorio).
  /// - **`userName`**: Nombre del usuario (obligatorio).
  /// - **`userDependency`**: Dependencia del usuario (obligatorio).
  const CustomDrawerMenu({
    super.key,
    required this.navigatorKey,
    required this.getUser,
    required this.userName,
    required this.userDependency,
  });

  @override
  ConsumerState<CustomDrawerMenu> createState() => _CustomDrawerMenuState();
}

class _CustomDrawerMenuState extends ConsumerState<CustomDrawerMenu> {
  /// Controlador para manejar la autenticación con Microsoft.
  late final AuthenticationMicrosoftController authenticationMicrosoft;

  /// Preferencias de datos del usuario.
  final userDataPrefs = UserDataPrefs();

  /// Controlador de autenticación de Microsoft.
  late final AuthMicrosoft microsoft;

  @override
  void initState() {
    super.initState();
    authenticationMicrosoft =
        ref.read(authenticationMicrosoftControllerProvider);
    microsoft = ref.read(authMicrosoftProvider);
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          SizedBox(
            height: 250,
            child: DrawerHeader(
              decoration: const BoxDecoration(
                color: Colors.white,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ClipOval(
                    child: Image.asset(
                      "assets/images/perfil.png",
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 5),
                  CustomText(
                    textAlign: TextAlign.center,
                    text: widget.userName,
                    fontSize: 2.0,
                    isBold: true,
                  ),
                  const SizedBox(height: 2.5),
                  CustomText(
                    text: widget.userDependency,
                    fontSize: Platform.isIOS ? 1.7 : 1.5,
                    textAlign: TextAlign.center,
                    textColor: Colors.grey,
                    maxLines: 3,
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 10),
            child: Column(
              children: [
                //perfil
                ListTile(
                    title: CustomText(
                        text: AppLocalizations.of(context)!.profile,
                        fontSize: 1.9),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ProfileView(),
                        ),
                      );
                    },
                    selected: true,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                      side:
                          const BorderSide(width: 0, color: Colors.transparent),
                    ),
                    selectedColor: Colors.cyan[100]),
                const SizedBox(height: 3),
                ListTile(
                  title: CustomText(
                      text: AppLocalizations.of(context)!.myreservations,
                      fontSize: 1.9),
                  selected: true,
                  //mis reservas
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ReservationTabBarView(),
                      ),
                    );
                  },
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                    side: const BorderSide(width: 0, color: Colors.transparent),
                  ),
                  selectedColor: Colors.cyan[100],
                ),
                //mis solicitudes
                ListTile(
                  title: CustomText(
                      text: AppLocalizations.of(context)!.myrequests,
                      fontSize: 1.9),
                  selected: true,
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const MyRequests(),
                      ),
                    );
                  },
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                    side: const BorderSide(width: 0, color: Colors.transparent),
                  ),
                  selectedColor: Colors.cyan[100],
                ),
                //viajes pendientes
                ListTile(
                  title: CustomText(
                      text: AppLocalizations.of(context)!.pendingTrips,
                      fontSize: 1.9),
                  selected: true,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const PendingTripsView(),
                      ),
                    );
                  },
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                    side: const BorderSide(width: 0, color: Colors.transparent),
                  ),
                  selectedColor: Colors.cyan[100],
                ),
                //embajadores
                ListTile(
                  title: CustomText(
                      text: AppLocalizations.of(context)!.ambassadors,
                      fontSize: 1.9),
                  selected: true,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const Ambassadors(),
                      ),
                    );
                  },
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                    side: const BorderSide(width: 0, color: Colors.transparent),
                  ),
                  selectedColor: Colors.cyan[100],
                ),
                //historial de viajes
                ListTile(
                  title: CustomText(
                      text: AppLocalizations.of(context)!.travelhistory,
                      fontSize: 1.9),
                  selected: true,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const TravelHistory(),
                      ),
                    );
                  },
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                    side: const BorderSide(width: 0, color: Colors.transparent),
                  ),
                  selectedColor: Colors.cyan[100],
                ),
                //preguntas frecuentes
                ListTile(
                  title: CustomText(
                      text: AppLocalizations.of(context)!
                          .frequentlyaskedquestions,
                      fontSize: 1.9),
                  selected: true,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const FrequentlyAskedQuestions(),
                      ),
                    );
                  },
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                    side: const BorderSide(width: 0, color: Colors.transparent),
                  ),
                  selectedColor: Colors.cyan[100],
                ),
                //politicas de privacidad
                ListTile(
                  title: CustomText(
                      text: AppLocalizations.of(context)!.privacypolicy,
                      fontSize: 1.9),
                  selected: true,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AccountAndPrivacy(),
                      ),
                    );
                  },
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                    side: const BorderSide(width: 0, color: Colors.transparent),
                  ),
                  selectedColor: Colors.cyan[100],
                ),
                ListTile(
                  title: CustomText(
                      text: AppLocalizations.of(context)!.settings,
                      fontSize: 1.9),
                  selected: true,
                  //Ajustes
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SettingsView(),
                      ),
                    );
                  },
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                    side: const BorderSide(width: 0, color: Colors.transparent),
                  ),
                  selectedColor: Colors.cyan[100],
                ),
                ListTile(
                  title: CustomText(
                      text: AppLocalizations.of(context)!.logout,
                      fontSize: 1.9),
                  selected: true,
                  //cerrar sesion
                  onTap: () async {
                    await microsoft.logoutUser();

                    if (mounted) {
                      await Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const LoginView()),
                      );
                    }
                  },
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                    side: const BorderSide(width: 0, color: Colors.transparent),
                  ),
                  selectedColor: Colors.cyan[100],
                ),
                //icono
                ListTile(
                  title: Center(
                    child: Row(
                      children: [
                        CustomText(
                            text: AppLocalizations.of(context)!.developby,
                            fontSize: 1.3,
                            textColor: Colors.grey),
                        Padding(
                          padding: const EdgeInsets.only(left: 8),
                          child: Image.asset(
                            'assets/images/logoInteia.png',
                            width: 70,
                            height: 70,
                            fit: BoxFit.contain,
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
