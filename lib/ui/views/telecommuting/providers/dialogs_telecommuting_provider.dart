import 'package:appimotion_plus/config/routers/app_router.dart';
import 'package:appimotion_plus/ui/views/telecommuting/dialogs/dialogs_telecommuting.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Este proveedor crea una instancia de `DialogsTelecommuting` utilizando el contexto actual de la aplicación.

final dialogsTelecommutingProvider = Provider<DialogsTelecommuting>((ref) {
  // Obtiene el contexto actual desde el `navigatorKeyProvider`.
  final context = ref.watch(navigatorKeyProvider).currentContext!;

  // Retorna una instancia de `DialogsTelecommuting` con el contexto.
  return DialogsTelecommuting(context);
});
