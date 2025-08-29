import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/config/routers/app_router.dart';
import 'package:appimotion_plus/controllers/employees/user_controller.dart';
import 'package:appimotion_plus/controllers/preferences/user_data_prefs.dart';
import 'package:appimotion_plus/ui/views/login/login_view.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/utils/responsive.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Clase `DeleteAccount`.
///
/// Este widget representa la vista para eliminar la cuenta del usuario.
/// Incluye un diseño que muestra advertencias, confirmaciones y un botón para proceder con la eliminación de la cuenta.
///
/// ### Características:
/// - Muestra un encabezado con el título "Eliminar cuenta".
/// - Proporciona advertencias visuales y textuales sobre las consecuencias de eliminar la cuenta.
/// - Incluye un botón que abre un cuadro de diálogo de confirmación antes de proceder.
/// - Navega de vuelta a la pantalla de inicio de sesión después de eliminar la cuenta.
///
/// ### Métodos principales:
/// - **`initState`**: Inicializa el controlador de registro de usuarios y el navegador personalizado.
/// - **`dispose`**: Limpia los recursos al destruir el widget.
/// - **`build`**: Construye la interfaz de usuario con advertencias y el botón de eliminación.
///
/// ### Parámetros:
/// - Este widget no recibe parámetros adicionales, pero utiliza un controlador para manejar la eliminación de la cuenta.
class DeleteAccount extends ConsumerStatefulWidget {
  /// Constructor de la clase `DeleteAccount`.
  const DeleteAccount({
    Key? key,
  }) : super(key: key);

  @override
  ConsumerState<DeleteAccount> createState() => _DeleteAccountState();
}

class _DeleteAccountState extends ConsumerState<DeleteAccount> {
  /// Controlador para manejar el registro de usuarios.
  late final RegisterUserController _registerController;

  /// Preferencias de datos del usuario.
  final userDataPrefs = UserDataPrefs();

  /// Navegador personalizado para manejar la navegación.
  late final CustomNavigator _customNavigator;

  @override
  void initState() {
    super.initState();
    _customNavigator = CustomNavigator(context);
    _registerController = ref.read(registerUserControllerProvider);
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Responsive responsive = Responsive.fromContext(context);
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.only(top: 50),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: () async {
                    Navigator.of(context).pop(true);
                  },
                  icon: const Icon(
                    Icons.arrow_back,
                    color: Color(0xFF003087),
                  ),
                ),
                CustomText(
                  text: AppLocalizations.of(context)!.deleteaccount,
                  fontSize: 2.7,
                  isBold: true,
                  textColor: const Color(0xFF003087),
                  textAlign: TextAlign.center,
                ),
                SizedBox(width: responsive.wp(10)),
              ],
            ),
          ),
          SizedBox(height: responsive.wp(10)),
          Center(
            child: ListTile(
              title: Text(
                AppLocalizations.of(context)!.wouldyoulike,
                style: TextStyle(
                  fontSize: responsive.wp(7),
                  color: const Color(0xFF003087),
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              contentPadding: EdgeInsets.all(responsive.wp(5)),
            ),
          ),
          SizedBox(height: responsive.wp(7)),
          Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Column(
                      children: [
                        Icon(
                          Icons.error_outline,
                          color: const Color.fromRGBO(254, 80, 0, 1),
                          size: responsive.wp(10),
                        ),
                        CustomText(
                          text: AppLocalizations.of(context)!.thisaction,
                          fontSize: responsive.wp(0.5),
                          isBold: true,
                          textColor: const Color.fromRGBO(254, 80, 0, 1),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: responsive.wp(5)),
              ],
            ),
          ),
          Center(
            child: ListTile(
              title: Text(
                AppLocalizations.of(context)!.ifyoudelete,
                style: TextStyle(
                  fontSize: responsive.wp(4),
                  color: const Color(0xFF003087),
                ),
                textAlign: TextAlign.center,
              ),
              contentPadding: EdgeInsets.all(responsive.wp(5)),
            ),
          ),
          SizedBox(height: responsive.wp(10)),
          Center(
            child: SizedBox(
              height: responsive.wp(10),
              width: responsive.wp(80),
              child: ElevatedButton(
                onPressed: () {
                  // Mostrar el diálogo de confirmación antes de eliminar la cuenta
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        title: Text(AppLocalizations.of(context)!.confirmation),
                        content: Text(AppLocalizations.of(context)!.areyousure),
                        actions: <Widget>[
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(),
                            child: Text(AppLocalizations.of(context)!.cancel),
                          ),
                          TextButton(
                            onPressed: () async {
                              await _registerController.deleteUserController();
                              _customNavigator
                                  .pushReplacement(const LoginView());
                            },
                            child: Text(AppLocalizations.of(context)!.delete),
                          ),
                        ],
                      );
                    },
                  );
                },
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.all<Color>(
                    Colors.red,
                  ),
                ),
                child: CustomText(
                  text: AppLocalizations.of(context)!.deleteaccount,
                  fontSize: responsive.wp(0.53),
                  textColor: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
