import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:appimotion_plus/config/routers/app_router.dart';
import 'package:appimotion_plus/ui/views/points/dialogs/redeem_points_dialog.dart';

/// Proveedor `redeemPointsDialogProvider`.
///
/// Este proveedor utiliza Riverpod para crear y gestionar instancias de la clase `RedeemPointsDialog`.
/// Proporciona acceso al diálogo de canje de puntos en cualquier parte de la aplicación.
///
/// ### Características:
/// - Utiliza `autoDispose` para liberar recursos automáticamente cuando el proveedor ya no es necesario.
/// - Obtiene el contexto actual de la navegación mediante `navigatorKeyProvider`.
/// - Crea una instancia de `RedeemPointsDialog` con el contexto actual.
///
/// ### Uso:
/// Este proveedor se puede consumir en cualquier parte de la aplicación para mostrar diálogos relacionados con el canje de puntos.
///
/// ### Ejemplo:
/// ```dart
/// final dialog = ref.read(redeemPointsDialogProvider);
/// dialog.prizeRedeemCorrectlyDialog(
///   title: "¡Canje exitoso!",
///   description: "Has canjeado tus puntos correctamente.",
/// );
/// ```
final redeemPointsDialogProvider =
    Provider.autoDispose<RedeemPointsDialog>((ref) {
  final context = ref.watch(navigatorKeyProvider).currentContext!;
  return RedeemPointsDialog(context: context);
});
