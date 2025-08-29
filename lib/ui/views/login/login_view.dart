import 'package:appimotion_plus/ui/widgets/dialogs/custom_dialogs.dart';
import 'package:appimotion_plus/utils/responsive.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:appimotion_plus/controllers/controllers.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'widgets/login_form.dart';

/// Clase `LoginView`.
///
/// Este widget representa la vista principal de inicio de sesión de la aplicación.
/// Permite a los usuarios acceder al formulario de inicio de sesión y muestra información adicional como la versión de la aplicación.
///
/// ### Características:
/// - Muestra un formulario de inicio de sesión (`LoginForm`).
/// - Muestra un diálogo de éxito si el registro fue exitoso.
/// - Muestra un mensaje si la aplicación está en modo de mantenimiento.
/// - Incluye información sobre la versión de la aplicación.
///
/// ### Parámetros:
/// - **`showSuccessDialog`**: Indica si se debe mostrar un diálogo de éxito al cargar la vista (opcional, por defecto `false`).
class LoginView extends ConsumerStatefulWidget {
  /// Indica si se debe mostrar un diálogo de éxito al cargar la vista.
  final bool showSuccessDialog;

  /// Constructor de la clase `LoginView`.
  ///
  /// ### Parámetros:
  /// - **`showSuccessDialog`**: Mostrar diálogo de éxito (opcional, por defecto `false`).
  const LoginView({super.key, this.showSuccessDialog = false});

  @override
  ConsumerState<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends ConsumerState<LoginView> {
  /// Controlador de superadministrador.
  late final SuperAdminController _superAdmin;

  /// Diálogos personalizados.
  late final CustomDialogs _customDialogs;

  /// Información del paquete de la aplicación.
  PackageInfo _packageInfo = PackageInfo(
    appName: 'Unknown',
    packageName: 'Unknown',
    version: 'Unknown',
    buildNumber: 'Unknown',
    buildSignature: 'Unknown',
    installerStore: 'Unknown',
  );

  /// Indica si la aplicación está en modo de mantenimiento.
  bool maintenance = false;

  @override
  void initState() {
    super.initState();
    _superAdmin = ref.read(superAdminControllerProvider);
    _initPackageInfo();
    _customDialogs = CustomDialogs(context: context);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.showSuccessDialog) {
        _customDialogs.approvedAlert(
          title: AppLocalizations.of(context)!.registrationSuccessful,
          description:
              AppLocalizations.of(context)!.registrationSuccessfulDescription,
        );
      }
    });
  }

  /// Inicializa la información del paquete y verifica el estado de mantenimiento.
  Future<void> _initPackageInfo() async {
    final info = await PackageInfo.fromPlatform();
    maintenance = await _superAdmin.maintenanceWindowController();
    if (!mounted) return;
    setState(() {
      _packageInfo = info;
    });
  }

  @override
  Widget build(BuildContext context) {
    final Responsive responsive = Responsive.fromContext(context);
    double widthSize = MediaQuery.of(context).size.width;
    if (widthSize > 600) {
      return const Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "De momento, esta app sólo está disponible para consulta en dispositivos móviles",
              ),
              SizedBox(
                height: 20,
              ),
              Center(
                child: Placeholder(
                  fallbackWidth: 110,
                  fallbackHeight: 110,
                  color: Color(0xFF003087),
                ),
              ),
            ],
          ),
        ),
      );
    }
    return Scaffold(
      body: GestureDetector(
        onTap: FocusScope.of(context).unfocus,
        child: Container(
          width: double.infinity,
          height: double.infinity,
          color: Colors.white,
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  CustomText(
                    text: AppLocalizations.of(context)!.test,
                    fontSize: 2.7,
                    textColor: const Color(0xFF003087),
                    textAlign: TextAlign.center,
                    isBold: true,
                  ),
                  Center(
                    child: Padding(
                      padding: EdgeInsets.only(top: responsive.dp(3)),
                      child: Image.asset(
                        "assets/images/logo.png",
                        width: 250,
                        height: 150,
                        color: const Color(0xFF003087),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Center(
                      child: LoginForm(
                        maintenance: maintenance,
                      ),
                    ),
                  ),
                  SizedBox(height: responsive.dp(8)),
                  _infoTile("${AppLocalizations.of(context)!.version} ",
                      _packageInfo.version),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _infoTile(String title, String subtitle) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CustomText(
          text: title,
          fontSize: 1.4,
          textColor: const Color(0xFF949695),
        ),
        CustomText(
          text: subtitle.isEmpty ? 'Not set' : subtitle,
          fontSize: 1.4,
        )
      ],
    );
  }
}
