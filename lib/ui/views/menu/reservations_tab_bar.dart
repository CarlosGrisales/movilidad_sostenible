import 'package:appimotion_plus/ui/views/shared_vehicle/reservation_carpooling_details.dart';
import 'package:appimotion_plus/ui/views/business_route/reservations_business_route_details.dart';
import 'package:flutter/material.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';

import '../../widgets/custom_text_style.dart';

/// Clase `ReservationTabBarView`.
///
/// Este widget muestra una vista con una barra de pestañas que permite al usuario navegar entre las reservas de viajes compartidos y las reservas de autobuses de la empresa.
///
/// ### Características:
/// - Implementa una barra de pestañas (`TabBar`) para cambiar entre dos vistas:
///   - Reservas de viajes compartidos.
///   - Reservas de autobuses de la empresa.
/// - Incluye un diseño responsivo para adaptarse a diferentes tamaños de pantalla.
/// - Proporciona un botón de retroceso para volver a la pantalla anterior.
///
/// ### Métodos principales:
/// - **`build`**: Construye la interfaz de usuario con la barra de pestañas y las vistas correspondientes.
///
/// ### Parámetros:
/// - Este widget no recibe parámetros adicionales.
class ReservationTabBarView extends StatelessWidget {
  /// Constructor de la clase `ReservationTabBarView`.
  const ReservationTabBarView({super.key});

  @override
  Widget build(BuildContext context) {
    return const ReservationMenu();
  }
}

/// Clase `ReservationMenu`.
///
/// Este widget implementa la lógica de la barra de pestañas y las vistas asociadas.
class ReservationMenu extends StatefulWidget {
  /// Constructor de la clase `ReservationMenu`.
  const ReservationMenu({super.key});

  @override
  State<ReservationMenu> createState() => _ReservationMenuState();
}

class _ReservationMenuState extends State<ReservationMenu> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        initialIndex: 0,
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () {
                if (Navigator.canPop(context)) {
                  Navigator.of(context).pop();
                }
              },
            ),
            title: CustomText(
              text: AppLocalizations.of(context)!.myreservations,
              fontSize: 2.5,
              isBold: false,
            ),
            bottom: TabBar(tabs: [
              CustomText(
                text: AppLocalizations.of(context)!.global_carpooling_text,
                fontSize: 1.7,
              ),
              CustomText(
                  text: AppLocalizations.of(context)!.companybus,
                  fontSize: 1.7),
            ]),
            foregroundColor: const Color(0xFF003087),
            centerTitle: true,
          ),
          body: const TabBarView(
            children: [
              ReservationCarpoolingDetails(),
              ReservationsDetails(),
            ],
          ),
        ));
  }
}
