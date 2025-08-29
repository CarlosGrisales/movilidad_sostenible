import 'dart:developer';

import 'package:appimotion_plus/config/routers/app_router.dart';
import 'package:appimotion_plus/controllers/employees/user_configuration_controller.dart';
import 'package:appimotion_plus/ui/views/register/register_form_first_information.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/utils/responsive.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:flutter_svg/flutter_svg.dart' show SvgPicture;
import 'package:appimotion_plus/config/l10n/app_localizations.dart';

/// Clase `RegisterVerificationCode`.
///
/// Este widget muestra una pantalla para que el usuario ingrese un código de verificación enviado a su correo electrónico durante el proceso de registro.
///
/// ### Características:
/// - Permite al usuario ingresar un código de verificación de 4 dígitos.
/// - Valida que el código ingresado tenga la longitud correcta.
/// - Permite reenviar el código de verificación al correo del usuario.
/// - Navega a la siguiente pantalla de registro si el código es válido.
///
/// ### Métodos principales:
/// - **`initState`**: Inicializa los controladores necesarios.
/// - **`_verificationCode`**: Valida el código ingresado y navega a la siguiente pantalla si es correcto.
/// - **`build`**: Construye la interfaz de usuario de la pantalla.
///
/// ### Parámetros:
/// - **`email`**: Correo electrónico del usuario al que se envió el código de verificación.
class RegisterVerificationCode extends ConsumerStatefulWidget {
  /// Correo electrónico del usuario.
  final String email;

  /// Constructor de la clase `RegisterVerificationCode`.
  const RegisterVerificationCode({super.key, required this.email});

  @override
  ConsumerState<RegisterVerificationCode> createState() =>
      _RegisterVerificationCodeState();
}

class _RegisterVerificationCodeState
    extends ConsumerState<RegisterVerificationCode> {
  String _codeAlert = "";
  String currentCode = "";
  final formKey = GlobalKey<FormState>();
  late final UserConfigurationController _userConfigurationController;
  late final CustomNavigator _navigator;

  @override
  void initState() {
    super.initState();
    _userConfigurationController = ref.read(userConfigurationProvider);
    _navigator = ref.read(customNavigatorProvider);
  }

  @override
  Widget build(BuildContext context) {
    final Responsive responsive = Responsive.fromContext(context);
    //final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: SvgPicture.asset(
            'assets/icons/Arrow_back.svg',
            colorFilter: const ColorFilter.mode(
              Color(0xFF003087),
              BlendMode.srcIn,
            ),
            height: 20,
          ),
          onPressed: Navigator.of(context).pop,
        ),
        title: CustomText(
            text: AppLocalizations.of(context)!.verification,
            fontSize: 2.6,
            isBold: true),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: responsive.dp(3)),
                CustomText(
                  text: AppLocalizations.of(context)!.verificationMessage,
                  fontSize: 1.7,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: responsive.dp(1)),
                CustomText(
                  text: widget.email,
                  fontSize: 1.7,
                  isBold: true,
                ),
                SizedBox(height: responsive.dp(5)),
                Form(
                  key: formKey,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 50),
                    child: Column(
                      children: [
                        PinCodeTextField(
                          length: 4,
                          cursorColor: Colors.black,
                          obscureText: false,
                          hintCharacter: '*',
                          animationType: AnimationType.fade,
                          pinTheme: PinTheme(
                              shape: PinCodeFieldShape.circle,
                              fieldHeight: 45,
                              fieldWidth: 45,
                              selectedColor: const Color(0xFF003087),
                              activeFillColor: Colors.white,
                              activeColor: const Color(0xFF003087),
                              selectedFillColor: Colors.white,
                              inactiveColor: const Color(0xFF003087),
                              inactiveFillColor: Colors.white),
                          animationDuration: const Duration(milliseconds: 300),
                          keyboardType: TextInputType.number,
                          enableActiveFill: true,
                          onCompleted: (v) {},
                          onChanged: (value) {
                            debugPrint(value);
                            setState(() {
                              currentCode = value;
                            });
                          },
                          beforeTextPaste: (text) {
                            return true;
                          },
                          appContext: context,
                        ),
                        CustomText(
                          text: _codeAlert,
                          fontSize: 1.4,
                          textColor: Colors.red,
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: responsive.dp(3)),
                CustomText(
                  text: AppLocalizations.of(context)!.verificationQuestion,
                  fontSize: 1.7,
                ),
                SizedBox(height: responsive.dp(3)),
                OutlinedButton(
                  style: ButtonStyle(
                      side: WidgetStateProperty.resolveWith<BorderSide>(
                    (Set<WidgetState> states) {
                      return const BorderSide(
                        color: Color(0xFF003087),
                        width: 1, // Ancho del borde
                      );
                    },
                  )),
                  onPressed: () async {
                    await _userConfigurationController
                        .resendverificationCodeController(email: widget.email);
                  },
                  child: CustomText(
                      text: AppLocalizations.of(context)!.reSend,
                      fontSize: 1.8,
                      isBold: true),
                ),
                SizedBox(height: responsive.dp(3)),
                IconButton(
                  key: const Key("verificationCodeButton"),
                  onPressed: () {
                    formKey.currentState!.validate();
                    if (currentCode.length != 4) {
                      setState(() {
                        _codeAlert = AppLocalizations.of(context)!
                            .register_verification_code_error_validation_text;
                      });
                      return;
                    } else {
                      setState(
                        () {
                          _codeAlert = '';
                        },
                      );
                      _verificationCode();
                    }
                  },
                  icon: Center(
                    child: Image.asset(
                      "assets/images/Solid_check_55.png",
                      width: 80,
                      height: 80,
                    ),
                  ),
                )
              ]),
        ),
      ),
    );
  }

  Future<void> _verificationCode() async {
    try {
      final success =
          await _userConfigurationController.verificationCodeController(
              email: widget.email, registedCode: currentCode);
      if (success) {
        _navigator.push(RegisterFirstInformation(email: widget.email));
      }
    } catch (e) {
      log("Error al obtener datos[${e.toString()}]");
    }
  }
}
