/// Proveedores para diálogos personalizados en la aplicación.
///
/// Estos proveedores utilizan `flutter_riverpod` para gestionar instancias de diferentes tipos
/// de diálogos personalizados, como diálogos de progreso, diálogos de sesión y diálogos genéricos.

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_session_dialogs.dart';
import 'package:appimotion_plus/config/routers/app_router.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_dialogs.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_progress_dialog.dart';

/// Proveedor para `CustomDialogs`.
///
/// Este proveedor crea una instancia de `CustomDialogs` utilizando el contexto actual de la navegación.
///
/// ### Uso:
/// - Proporciona métodos para mostrar diálogos genéricos, como errores o confirmaciones.
final customDialogsProvider = Provider.autoDispose<CustomDialogs>((ref) {
  final context = ref.watch(navigatorKeyProvider).currentContext!;
  return CustomDialogs(context: context);
});

/// Proveedor para `CustomProgressDialog`.
///
/// Este proveedor crea una instancia de `CustomProgressDialog` utilizando el contexto actual de la navegación.
///
/// ### Uso:
/// - Proporciona un diálogo de progreso para indicar que una operación está en curso.
final customProgressDialogProvider =
    Provider.autoDispose<CustomProgressDialog>((ref) {
  final context = ref.watch(navigatorKeyProvider).currentContext!;
  return CustomProgressDialog(context: context);
});

/// Proveedor para `CustomSessionDialogs`.
///
/// Este proveedor crea una instancia de `CustomSessionDialogs` utilizando el contexto actual de la navegación.
///
/// ### Uso:
/// - Proporciona métodos para mostrar diálogos relacionados con la sesión del usuario,
///   como el manejo de sesiones expiradas.
final customSessionDialogsProvider =
    Provider.autoDispose<CustomSessionDialogs>((ref) {
  final context = ref.watch(navigatorKeyProvider).currentContext!;
  return CustomSessionDialogs(context: context);
});
