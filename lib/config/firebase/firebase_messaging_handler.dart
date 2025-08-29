import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

/// Manejador de mensajes en segundo plano para Firebase Messaging.
///
/// Esta función se ejecuta cuando la aplicación recibe un mensaje de notificación
/// mientras está en segundo plano o terminada. Inicializa Firebase antes de procesar
/// el mensaje recibido.
///
/// Parámetros:
/// - [message]: El mensaje remoto recibido desde Firebase Cloud Messaging.
///
/// Retorna un [Future] que se completa cuando la inicialización de Firebase finaliza.

Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
}
