import 'package:appimotion_plus/controllers/employees/user_controller.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/ui/widgets/custom_textfield.dart';
import 'package:appimotion_plus/utils/responsive.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';

/// Clase `RegisterInitialForm`.
///
/// Este widget muestra un formulario inicial de registro donde el usuario puede ingresar su correo electrónico para registrarse.
///
/// ### Características:
/// - Valida el correo electrónico ingresado por el usuario.
/// - Muestra un mensaje de error si el correo es inválido o está vacío.
/// - Envía el correo electrónico al controlador para iniciar el proceso de registro.
///
/// ### Métodos principales:
/// - **`initState`**: Inicializa el controlador de registro.
/// - **`_submit`**: Valida el formulario y envía los datos al controlador.
/// - **`build`**: Construye la interfaz de usuario del formulario.
///
/// ### Parámetros:
/// - Este widget no recibe parámetros adicionales.
class RegisterInitialForm extends ConsumerStatefulWidget {
  /// Constructor de la clase `RegisterInitialForm`.
  const RegisterInitialForm({super.key});

  @override
  ConsumerState<RegisterInitialForm> createState() => _RegisterInitialForm();
}

class _RegisterInitialForm extends ConsumerState<RegisterInitialForm> {
  /// Clave global para el formulario.
  final GlobalKey<FormState> _formKey = GlobalKey();

  /// Mensaje de alerta para el correo electrónico.
  String _emailAlert = '';

  /// Controlador para manejar el registro del usuario.
  late RegisterUserController _authController;

  /// Controlador de texto para el campo de correo electrónico.
  final TextEditingController _emailController =
      TextEditingController(text: "");

  /// Correo electrónico ingresado por el usuario.
  String _email = '';

  @override
  void initState() {
    super.initState();
    _authController = ref.read(registerUserControllerProvider);
  }

  Future<void> _submit() async {
    final isOk = _formKey.currentState!.validate();
    if (isOk) {
      await _authController.registerInitialUserController(email: _email);
    }
  }

  @override
  Widget build(BuildContext context) {
    final Responsive responsive = Responsive.fromContext(context);
    return Center(
      child: Container(
        constraints: BoxConstraints(
          maxWidth: responsive.isTablet ? 430 : 360,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomTextField(
                    label: AppLocalizations.of(context)!.bussinesEmail,
                    keyboardType: TextInputType.emailAddress,
                    hintText: "ejemplo@empresa.com.co",
                    labelColor: const Color(0xFF003087),
                    obscureText: false,
                    controller: _emailController,
                    fillColor: Colors.white,
                    onChanged: (text) {
                      setState(() {
                        _email = text;
                        _emailAlert = '';
                      });
                    },
                    validator: (value) {
                      final emailRegExp = RegExp(
                          r'^[a-zA-Z0-9._]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
                      if (value == null || value.trim().isEmpty) {
                        return 'El correo es obligatorio';
                      }
                      if (!emailRegExp.hasMatch(value.trim())) {
                        return AppLocalizations.of(context)!.invalidEmail;
                      }
                      return null;
                    },
                  ),
                  CustomText(
                    text: _emailAlert,
                    fontSize: 1.4,
                    textColor: Colors.white,
                  ),
                  SizedBox(height: responsive.dp(1.5)),
                  SizedBox(
                    height: 50,
                    width: double.infinity,
                    child: Directionality(
                      textDirection: TextDirection.rtl,
                      child: ElevatedButton(
                        onPressed: () {
                          _submit();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF003087),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30.0),
                            side: const BorderSide(color: Color(0xFF003087)),
                          ),
                        ),
                        child: Text(
                          AppLocalizations.of(context)!.singUp,
                          style: GoogleFonts.nunito(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
