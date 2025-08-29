/// Proveedor de localizaciones de la aplicación.
///
/// Este proveedor utiliza `flutter_riverpod` para proporcionar acceso a las
/// localizaciones de la aplicación (`AppLocalizations`) basándose en el contexto actual.
///
/// ### Dependencias:
/// - **`navigatorKeyProvider`**: Proveedor que expone la clave del navegador para acceder al contexto.
///
/// ### Uso:
/// Este proveedor se utiliza para obtener las traducciones localizadas en la aplicación.
import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/config/routers/app_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Proveedor de `AppLocalizations` para manejar las traducciones.
final appLocalizationsProvider = Provider<AppLocalizations>((ref) {
  /// Obtiene el contexto actual desde el `navigatorKeyProvider`.
  final context = ref.watch(navigatorKeyProvider).currentContext!;

  /// Retorna las localizaciones basadas en el contexto actual.
  return AppLocalizations.of(context)!;
});
