import 'dart:developer';

import 'package:appimotion_plus/config/routers/app_router.dart';
import 'package:appimotion_plus/controllers/employees/user_controller.dart';
import 'package:appimotion_plus/controllers/preferences/user_data_prefs.dart';
import 'package:appimotion_plus/models/manegement/category_model.dart';
import 'package:appimotion_plus/models/manegement/final_register_model.dart';
import 'package:appimotion_plus/ui/views/login/login_view.dart';
import 'package:appimotion_plus/ui/widgets/custom_button_transport.dart';
import 'package:appimotion_plus/ui/widgets/custom_button_transport_expandable.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_dialogs.dart';
import 'package:appimotion_plus/utils/responsive.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart' show SvgPicture;
import 'package:appimotion_plus/config/l10n/app_localizations.dart';

/// Clase `RegisterFirsTransport`.
///
/// Este widget muestra un formulario para que el usuario seleccione su medio de transporte usual durante el proceso de registro.
///
/// ### Características:
/// - Permite al usuario seleccionar un medio de transporte de una lista.
/// - Valida que se haya seleccionado un medio de transporte antes de continuar.
/// - Navega a la pantalla de inicio de sesión si el registro es exitoso.
///
/// ### Métodos principales:
/// - **`initState`**: Inicializa los controladores y obtiene el código del usuario.
/// - **`_buildListVehicle`**: Construye la lista de opciones de transporte.
/// - **`_submit`**: Valida el formulario y envía los datos al controlador.
/// - **`build`**: Construye la interfaz de usuario del formulario.
///
/// ### Parámetros:
/// - **`futureHeadquarter`**: Lista de categorías de transporte disponibles.
/// - **`clientId`**: Identificador del cliente.
/// - **`firstInformationModel`**: Información personal del usuario.
/// - **`workInformationModel`**: Información laboral del usuario.
/// - **`email`**: Correo electrónico del usuario.
class RegisterFirsTransport extends ConsumerStatefulWidget {
  /// Lista de categorías de transporte disponibles.
  final List<CategoryClaimsModel> futureHeadquarter;

  /// Identificador del cliente.
  final String clientId;

  /// Información personal del usuario.
  final FirstInformationModel firstInformationModel;

  /// Información laboral del usuario.
  final WorkInformationModel workInformationModel;

  /// Correo electrónico del usuario.
  final String email;

  /// Constructor de la clase `RegisterFirsTransport`.
  const RegisterFirsTransport({
    super.key,
    required this.futureHeadquarter,
    required this.clientId,
    required this.firstInformationModel,
    required this.workInformationModel,
    required this.email,
  });

  @override
  ConsumerState<RegisterFirsTransport> createState() =>
      _RegisterFirsTransportState();
}

class _RegisterFirsTransportState extends ConsumerState<RegisterFirsTransport> {
  String usualTranportationId = '';
  String _transportIdAlert = '';
  List<Widget> vehicles = [];
  final GlobalKey<FormState> _formKey = GlobalKey();
  late final RegisterUserController _registerController;
  late final CustomNavigator _customNavigator;

  final userDataPrefs = UserDataPrefs();
  String? codigo;

  @override
  void initState() {
    super.initState();
    _customNavigator = CustomNavigator(context);
    _registerController = ref.read(registerUserControllerProvider);
    getUserCode();
  }

  Future<void> getUserCode() async {
    codigo = await userDataPrefs.getUserCode();
  }

  @override
  Widget build(BuildContext context) {
    VehicleInformationModel? vehicleInformationModel;
    final Responsive responsive = Responsive.fromContext(context);

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: SvgPicture.asset(
            'assets/icons/Arrow_back.svg',
            colorFilter:
                const ColorFilter.mode(Color(0xFF003087), BlendMode.srcIn),
            height: 20,
          ),
          onPressed: Navigator.of(context).pop,
        ),
        title: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          const Icon(Icons.circle_outlined, color: Color(0xFF003087), size: 14),
          SizedBox(width: responsive.dp(1)),
          const Icon(Icons.circle_outlined, color: Color(0xFF003087), size: 14),
          SizedBox(width: responsive.dp(1)),
          const Padding(
              padding: EdgeInsets.only(right: 55),
              child: Icon(Icons.circle_rounded,
                  color: Color(0xFF003087), size: 14))
        ]),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                CustomText(
                  showAsterisk: true,
                  text: AppLocalizations.of(context)!.usualTransport,
                  fontSize: 1.8,
                  textColor: const Color.fromARGB(255, 57, 56, 56),
                ),
                const SizedBox(height: 20),
                _buildListVehicle(widget.futureHeadquarter),
                CustomText(
                  text: _transportIdAlert,
                  fontSize: 1.4,
                  textColor: Colors.red,
                ),
                CustomText(
                  text: AppLocalizations.of(context)!.fieldswith,
                  fontSize: 1.4,
                  textColor: const Color.fromARGB(255, 57, 56, 56),
                ),
                SizedBox(height: responsive.dp(3.5)),
                IconButton(
                  key: const Key('submitButton'),
                  onPressed: () {
                    bool isValid = true;
                    if (usualTranportationId.isEmpty) {
                      setState(() {
                        _transportIdAlert = AppLocalizations.of(context)!
                            .register_form_transport_error_vehicles_selected;
                      });
                      isValid = false;
                    }
                    if (isValid) {
                      vehicleInformationModel = VehicleInformationModel(
                          usualTranportationId: usualTranportationId);
                      _submit(vehicleInformationModel!);
                    }
                  },
                  icon: Center(
                    child: Image.asset(
                      "assets/images/Solid_check_55.png",
                      width: 80,
                      height: 80,
                    ),
                  ),
                ),
                SizedBox(height: responsive.dp(2)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildListVehicle(List<CategoryClaimsModel> data) {
    final Responsive responsive = Responsive.fromContext(context);
    List<Widget> vehicles = [];

    for (int index = 0; index < data.length; index++) {
      var vehicle = data[index];
      List<String> vehicleTypeNames = [];

      // Iterar sobre los vehiculeTypes para obtener los nombres
      for (var vehicleType in vehicle.vehicleTypes) {
        vehicleTypeNames.add(vehicleType.transportationName);
      }

      vehicles.add(
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: responsive.dp(1)),
            if (vehicle.vehicleTypes.length > 1)
              ExpandableButton(
                buttonText: vehicle.vehicleCategory,
                iconData: 'assets/icons/${vehicle.urlIcon}',
                additionalContent: vehicle,
                onPressed: (index) {
                  // Obtener el vehicleTypeId de vehiculeTypes
                  setState(() {
                    usualTranportationId =
                        vehicle.vehicleTypes[index].vehicleTypeId;
                  });
                },
                selectedId: usualTranportationId,
              )
            else
              CustomButtonTransport(
                buttonText: vehicle.vehicleCategory,
                iconData: 'assets/icons/${vehicle.urlIcon}',
                isSelected: vehicle.vehicleTypes[0].vehicleTypeId ==
                    usualTranportationId,
                onPressed: () {
                  setState(() {
                    if (usualTranportationId ==
                        vehicle.vehicleTypes[0].vehicleTypeId) {
                      usualTranportationId = '';
                    } else {
                      usualTranportationId =
                          vehicle.vehicleTypes[0].vehicleTypeId;
                    }
                  });
                },
              ),
            const SizedBox(height: 10),
            // Otro contenido del bottom sheet aquí
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 10),
        // Agregar los vehículos a la lista
        ...vehicles,
      ],
    );
  }

  Future<void> _submit(VehicleInformationModel vehicleInformationModel) async {
    final isOk = _formKey.currentState!.validate();
    if (!isOk) return;

    try {
      final isSuccess = await _registerController.registerFinalUserController(
        vehiclieInformation: vehicleInformationModel.usualTranportationId,
        firstInformation: widget.firstInformationModel,
        workInformation: widget.workInformationModel,
        codigo: codigo!,
        clientId: widget.clientId,
      );

      if (isSuccess) {
        _customNavigator
            .pushAndRemoveUntil(const LoginView(showSuccessDialog: true));
      } else {
        _showErrorDialog();
      }
    } catch (e) {
      log('Error al obtener categorías: $e');
    }
  }

  /// Muestra un diálogo de error en caso de fallo
  void _showErrorDialog() {
    CustomDialogs(context: context).errorAlert(
        title: "¡Ups!",
        description: AppLocalizations.of(context)!.somethingWentWrong);
  }
}
