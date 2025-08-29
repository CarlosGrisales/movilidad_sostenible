import 'package:appimotion_plus/controllers/notification/notification_contoller.dart';
import 'package:appimotion_plus/controllers/preferences/user_data_prefs.dart';
import 'package:appimotion_plus/models/notification/notification_model.dart';
import 'package:appimotion_plus/ui/views/menu/my_requests.dart';
import 'package:appimotion_plus/ui/views/menu/pending_trips_view.dart';
import 'package:appimotion_plus/ui/views/menu/reservations_tab_bar.dart';
import 'package:appimotion_plus/ui/views/telecommuting/remote_work.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:flutter/material.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'widgets/customcardnotification.dart';

/// Clase `NotificationstHomeView`.
///
/// Este widget representa la vista principal para mostrar y gestionar notificaciones.
///
/// ### Características:
/// - Muestra una lista de notificaciones.
/// - Cada notificación incluye un título, contenido y estado.
/// - Permite realizar acciones específicas según el tipo de notificación.
///

class NotificationstHomeView extends ConsumerStatefulWidget {
  const NotificationstHomeView({
    Key? key,
  }) : super(key: key);

  @override
  ConsumerState<NotificationstHomeView> createState() =>
      _NotificationsHomeViewState();
}

class _NotificationsHomeViewState
    extends ConsumerState<NotificationstHomeView> {
  final userDataPrefs = UserDataPrefs();
  List<NotificationData> notification = [];
  late final NotificationsController _notificationController;

  @override
  void initState() {
    super.initState();
    _notificationController = ref.read(notificationsControllerProvider);
    _getNotifications();
  }

  Future<void> _getNotifications() async {
    final List<NotificationData> response =
        await _notificationController.fetchNotifications();
    setState(() {
      notification = response;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          foregroundColor: const Color(0xFF003087),
          title: CustomText(
            text: AppLocalizations.of(context)!.notifications,
            fontSize: 2.5,
            isBold: true,
            textAlign: TextAlign.center,
          ),
          centerTitle: true,
          leading: IconButton(
            onPressed: () async {
              Navigator.of(context).pop(true);
            },
            icon: const Icon(
              Icons.arrow_back,
            ),
          ),
        ),
        body: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(
              child: ListView.builder(
            itemCount: notification.length,
            itemBuilder: (context, index) {
              final NotificationData travelNotification = notification[index];
              return SingleChildScrollView(
                  child: Column(children: [
                Column(
                  children: [
                    const SizedBox(height: 25),
                    CustomCardNotification(
                      key: Key('notification_card_$index'),
                      titulo: travelNotification.header!.title!,
                      content: travelNotification.body!.content!,
                      status: travelNotification.statusNotification!,
                      action: () {
                        getTypeNotification(
                            travelNotification.detail!.typeNotification!);
                      },
                    ),
                  ],
                )
              ]));
            },
          ))
        ]));
  }

  getTypeNotification(String type) {
    switch (type) {
      case "Regular":
        debugPrint("Regular");
        break;
      case "Telecommuting":
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const RemoteWork(),
          ),
        );
        break;
      case "Carpooling":
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const PendingTripsView(),
          ),
        );
        break;
      case "CarpoolingPassengerRequest":
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const MyRequests(),
          ),
        );
        break;
      case "CarpoolingDriverAcceptRequest":
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const ReservationTabBarView(),
          ),
        );
        break;
      case "CarpoolingDriverReject":
        debugPrint("CarpoolingDriverReject");
        break;
      case "CarpoolingDriverStart":
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const ReservationTabBarView(),
          ),
        );
        break;
      default:
        debugPrint("Regular");
        break;
    }
  }
}
