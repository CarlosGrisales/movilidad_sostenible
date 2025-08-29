/// Proveedor de notificaciones de Firebase.
///
/// Este proveedor utiliza `flutter_riverpod` para gestionar el estado de las notificaciones
/// de Firebase, incluyendo el manejo de permisos, recepción de mensajes y almacenamiento
/// de notificaciones recibidas.
///
/// ### Dependencias:
/// - **`FirebaseMessaging`**: Para interactuar con el servicio de mensajería de Firebase.
/// - **`UserDataPrefs`**: Para almacenar y recuperar el token de Firebase.
///
/// ### Uso:
/// Este proveedor se utiliza para gestionar las notificaciones push en la aplicación.
import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:appimotion_plus/controllers/preferences/user_data_prefs.dart';
import 'package:appimotion_plus/models/entities/notifications/push_message.dart';

/// Proveedor de estado para las notificaciones.
final notificationsProvider =
    StateNotifierProvider<NotificationsNotifier, NotificationsState>(
        (ref) => NotificationsNotifier());

/// Notificador para gestionar el estado de las notificaciones.
class NotificationsNotifier extends StateNotifier<NotificationsState> {
  final FirebaseMessaging messaging = FirebaseMessaging.instance;
  bool _isFetchingToken = false;
  final bool _isPlatformAndroid;

  /// Constructor de la clase `NotificationsNotifier`.
  NotificationsNotifier({bool? isPlatformAndroid})
      : _isPlatformAndroid = isPlatformAndroid ?? Platform.isAndroid,
        super(const NotificationsState()) {
    _initialStatusCheck();
    _onForegroundMessage();
  }

  /// Cambia el estado de las notificaciones según el estado de autorización.
  void _notificationStatusChanged(AuthorizationStatus status) {
    if (state.status != status) {
      state = state.copyWith(status: status);
      if (status == AuthorizationStatus.authorized) {
        _getFCMToken();
      }
    }
  }

  /// Maneja la recepción de un mensaje push.
  void _onPushMessageReceived(PushMessage pushMessage) {
    state = state.copyWith(
      notifications: [pushMessage, ...state.notifications],
    );
  }

  /// Verifica el estado inicial de las notificaciones.
  void _initialStatusCheck() async {
    final settings = await messaging.getNotificationSettings();
    _notificationStatusChanged(settings.authorizationStatus);
  }

  /// Obtiene el token de Firebase Cloud Messaging (FCM).
  void _getFCMToken() async {
    if (state.status != AuthorizationStatus.authorized || _isFetchingToken) {
      return;
    }

    _isFetchingToken = true;

    final currentToken = await UserDataPrefs().getFirebaseToken();

    if (currentToken == "") {
      final token = await messaging.getToken();
      if (token != null) {
        await UserDataPrefs().setFirebaseToken(token);
      }
    }

    _isFetchingToken = false;
  }

  /// Maneja un mensaje remoto recibido.
  void handleRemoteMessage(RemoteMessage message) {
    if (message.notification == null) return;

    final notification = PushMessage(
      messageId:
          message.messageId?.replaceAll(':', '').replaceAll('%', '') ?? '',
      title: message.notification?.title ?? '',
      body: message.notification?.body ?? '',
      sentDate: message.sentTime ?? DateTime.now(),
      data: message.data,
      imageUrl: _isPlatformAndroid
          ? message.notification?.android?.imageUrl
          : message.notification?.apple?.imageUrl,
    );

    _onPushMessageReceived(notification);
  }

  /// Escucha mensajes en primer plano.
  void _onForegroundMessage() {
    FirebaseMessaging.onMessage.listen(handleRemoteMessage);
  }

  /// Solicita permisos para recibir notificaciones.
  void requestPermission() async {
    final settings = await messaging.requestPermission(
      alert: true,
      criticalAlert: true,
      badge: true,
      sound: true,
    );
    _notificationStatusChanged(settings.authorizationStatus);
  }

  /// Obtiene un mensaje por su ID.
  PushMessage? getMessageById(String pushMessageId) {
    return state.notifications.firstWhere(
      (element) => element.messageId == pushMessageId,
    );
  }
}

/// Estado de las notificaciones.
class NotificationsState {
  final AuthorizationStatus status;
  final List<PushMessage> notifications;

  /// Constructor de la clase `NotificationsState`.
  const NotificationsState({
    this.status = AuthorizationStatus.notDetermined,
    this.notifications = const [],
  });

  /// Crea una copia del estado con valores actualizados.
  NotificationsState copyWith({
    AuthorizationStatus? status,
    List<PushMessage>? notifications,
  }) =>
      NotificationsState(
        status: status ?? this.status,
        notifications: notifications ?? this.notifications,
      );
}
