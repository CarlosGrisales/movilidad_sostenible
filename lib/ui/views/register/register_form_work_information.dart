import 'package:appimotion_plus/config/routers/app_router.dart';
import 'package:appimotion_plus/controllers/manegement/category_controller.dart';
import 'package:appimotion_plus/models/manegement/final_register_model.dart';
import 'package:appimotion_plus/models/manegement/headquarter_model.dart';
import 'package:appimotion_plus/ui/views/register/register_form_transport.dart';
import 'package:appimotion_plus/ui/views/register/term_and_conditions_view.dart';
import 'package:appimotion_plus/ui/views/register/processing_personal_data.dart';
import 'package:appimotion_plus/ui/widgets/custom_dropdown.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/ui/widgets/custom_textfield.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_dialogs.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_progress_dialog.dart';
import 'package:appimotion_plus/utils/responsive.dart';
import 'package:appimotion_plus/controllers/manegement/headquarter_controller.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_svg/flutter_svg.dart' show SvgPicture;
import 'package:appimotion_plus/config/l10n/app_localizations.dart';

/// Clase `RegisterWorkInformation`.
///
/// Este widget muestra un formulario para que el usuario ingrese su información laboral durante el proceso de registro.
///
/// ### Características:
/// - Permite al usuario ingresar su dirección, sede, zona, área y días trabajados.
/// - Valida los campos ingresados, mostrando mensajes de error si son inválidos o están vacíos.
/// - Recupera datos de sedes desde un controlador.
/// - Navega a la siguiente pantalla de selección de transporte si los datos son válidos.
///
/// ### Métodos principales:
/// - **`initState`**: Inicializa los controladores y carga los datos necesarios.
/// - **`loadData`**: Recupera los datos de sedes desde el controlador.
/// - **`_submit`**: Valida el formulario y envía los datos al controlador.
/// - **`build`**: Construye la interfaz de usuario del formulario.
///
/// ### Parámetros:
/// - **`clienteId`**: Identificador del cliente.
/// - **`userId`**: Identificador del usuario.
/// - **`email`**: Correo electrónico del usuario.
/// - **`firstInformationModel`**: Información personal del usuario.
class RegisterWorkInformation extends ConsumerStatefulWidget {
  /// Identificador del cliente.
  final String clienteId;

  /// Identificador del usuario.
  final String userId;

  /// Correo electrónico del usuario.
  final String email;

  /// Información personal del usuario.
  final FirstInformationModel firstInformationModel;

  /// Constructor de la clase `RegisterWorkInformation`.
  const RegisterWorkInformation({
    super.key,
    required this.userId,
    required this.clienteId,
    required this.firstInformationModel,
    required this.email,
  });

  @override
  ConsumerState<RegisterWorkInformation> createState() =>
      _RegisterWorkInformationState();
}

class _RegisterWorkInformationState
    extends ConsumerState<RegisterWorkInformation> {
  /// Clave global para el formulario.
  final GlobalKey<FormState> _formKey = GlobalKey();

  /// Controlador de texto para el campo de dirección.
  final TextEditingController _direccionController =
      TextEditingController(text: "");

  /// Mensajes de alerta para los campos.
  String _direccion = '';
  String _direccionAlert = '';
  String _sedeAlert = '';
  String _zoneAlert = '';
  String _dependenciaAlert = '';
  String _terminosCondicionesAlert = '';
  String _tratamientosDatosPersonalesAlert = '';
  String _workedDaysAlert = '';

  /// Sede seleccionada por el usuario.
  HeadquartersModel? selectedSede;

  /// Área seleccionada por el usuario.
  AreaModel? selectedArea;

  /// Zona seleccionada por el usuario.
  CityModel? selectedZone;

  /// Lista de días seleccionados por el usuario.
  final List<String> _selectedDays = [];

  /// Listas filtradas de áreas y zonas.
  List<AreaModel> filteredAreas = [];
  List<CityModel> filteredZones = [];

  /// Estado de expansión del formulario.
  bool _isExpanded = false;

  /// Estado de aceptación de términos y condiciones.
  bool _terminos = false;

  /// Estado de aceptación de tratamiento de datos personales.
  bool _datosPersonales = false;

  /// Controladores para manejar datos de sedes y categorías.
  late final HeadquarterController _headquarterController;
  late final CategoryController _categoryController;

  /// Diálogos y navegadores personalizados.
  late final CustomProgressDialog _customProgressDialog;
  late final CustomDialogs _customDialogs;
  late final CustomNavigator _customNavigator;

  /// Lista de sedes disponibles.
  final List<HeadquartersModel> headquarters = [];

  @override
  void initState() {
    super.initState();
    _customDialogs = CustomDialogs(context: context);
    _customProgressDialog = CustomProgressDialog(context: context);
    _customNavigator = ref.read(customNavigatorProvider);
    _headquarterController = ref.read(headquarterControllerProvider);
    _categoryController = ref.read(categoryControllerProvider);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      loadData();
    });
  }

  void loadData() async {
    try {
      _customProgressDialog.show();
      headquarters.clear();
      // Llamar al método y obtener solo headquarterInfo
      final headquarterData = await _headquarterController
          .headquarterVerifyController(clientId: widget.clienteId);
      headquarters.addAll(headquarterData);

      _customProgressDialog.dissmiss();
      setState(() {});
    } catch (e) {
      _customProgressDialog.dissmiss();
      _showErrorDialog();
    }
  }

  Future<void> _submit(WorkInformationModel workInformationModel) async {
    final isOk = _formKey.currentState!.validate();
    if (!isOk) return;

    try {
      final categoryInfo = await _categoryController.categoryVerifyController(
        clienteId: widget.clienteId,
        email: widget.email,
        firstInformationModel: widget.firstInformationModel,
        workInformationModel: workInformationModel,
      );

      if (categoryInfo.isNotEmpty) {
        _customNavigator.push(RegisterFirsTransport(
          futureHeadquarter: categoryInfo, // Lista de categorías obtenida
          email: widget.email,
          firstInformationModel: widget.firstInformationModel,
          workInformationModel: workInformationModel,
          clientId: widget.clienteId,
        ));
        return;
      }

      _showErrorDialog();
    } catch (e) {
      _showErrorDialog();
    }
  }

  void _showErrorDialog() {
    _customDialogs.errorAlert(
      title: "¡Ups!",
      description: AppLocalizations.of(context)!.somethingWentWrong,
    );
  }

  @override
  void dispose() {
    _direccionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Responsive responsive = Responsive.fromContext(context);
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: SvgPicture.asset(
            'assets/icons/Arrow_back.svg',
            colorFilter: const ColorFilter.mode(
              Color(0xFF003087), // Color del ícono
              BlendMode.srcIn, // Modo de mezcla para aplicar el color
            ),
            height: 20,
          ),
          onPressed: Navigator.of(context).pop,
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.circle_outlined,
              color: Color(0xFF003087),
              size: 14,
            ),
            SizedBox(width: responsive.dp(1)),
            const Icon(
              Icons.circle_rounded,
              color: Color(0xFF003087),
              size: 14,
            ),
            SizedBox(width: responsive.dp(1)),
            const Padding(
              padding: EdgeInsets.only(right: 55),
              child: Icon(
                Icons.circle_outlined,
                color: Color(0xFF003087),
                size: 14,
              ),
            ),
          ],
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
          child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: formRegistreWork(headquarters),
      )),
    );
  }

  Widget formRegistreWork(dataHeadquarter) {
    final Responsive responsive = Responsive.fromContext(context);
    final colors = Theme.of(context).colorScheme;
    return SizedBox(
      width: responsive.isTablet ? 430 : 360,
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              SizedBox(height: responsive.dp(5)),
              CustomTextField(
                key: const Key('addressField'),
                showAsterisk: true,
                label: AppLocalizations.of(context)!.address,
                keyboardType: TextInputType.name,
                hintText: "Calle 8 #65-96",
                labelColor: const Color.fromARGB(255, 57, 56, 56),
                obscureText: false,
                controller: _direccionController,
                onChanged: (text) {
                  setState(() {
                    _direccion = text;
                    _direccionAlert = '';
                  });
                },
              ),
              CustomText(
                text: _direccionAlert,
                fontSize: 1.4,
                textColor: Colors.red,
              ),
              SizedBox(height: responsive.dp(1)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: CustomText(
                  showAsterisk: true,
                  text: AppLocalizations.of(context)!
                      .register_form_work_information_headquarter_text,
                  fontSize: 1.6,
                  textColor: Colors.black87,
                ),
              ),
              SizedBox(height: responsive.dp(0.5)),
              CustomDropdown<HeadquartersModel>(
                value: selectedSede,
                hintText: AppLocalizations.of(context)!
                    .register_form_work_information_headquarter_picker,
                items: dataHeadquarter,
                itemLabel: (sede) => sede.headquartersName,
                onChanged: (sede) {
                  setState(() {
                    selectedSede = sede;
                    selectedZone = null;
                    selectedArea = null;
                    if (sede != null) {
                      // Filtrar las áreas y zonas correspondientes a la sede seleccionada
                      filteredAreas = sede.areas;
                      filteredZones = [
                        sede.headquartersZone!.countryState.cities
                      ];
                    } else {
                      // Si sede es null, vaciar las listas filtradas
                      filteredAreas = [];
                      filteredZones = [];
                    }
                  });
                },
              ),
              CustomText(
                text: _sedeAlert,
                fontSize: 1.4,
                textColor: Colors.red,
              ),
              SizedBox(height: responsive.dp(1)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: CustomText(
                  showAsterisk: true,
                  text: AppLocalizations.of(context)!
                      .register_form_work_information_work_zone_text,
                  fontSize: 1.6,
                  textColor: const Color.fromARGB(255, 57, 56, 56),
                ),
              ),
              SizedBox(height: responsive.dp(0.5)),
              CustomDropdown<CityModel>(
                value: selectedZone,
                hintText: AppLocalizations.of(context)!
                    .register_form_work_information_work_zone_picker,
                items: filteredZones,
                itemLabel: (zona) => zona.cityName,
                onChanged: (zona) {
                  setState(() {
                    selectedZone = zona;
                  });
                },
              ),
              CustomText(
                text: _zoneAlert,
                fontSize: 1.4,
                textColor: Colors.red,
              ),
              SizedBox(height: responsive.dp(1)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: CustomText(
                  showAsterisk: true,
                  text: AppLocalizations.of(context)!
                      .register_form_work_information_dependency_text,
                  fontSize: 1.6,
                  textColor: const Color.fromARGB(255, 57, 56, 56),
                ),
              ),
              SizedBox(height: responsive.dp(0.5)),
              CustomDropdown<AreaModel>(
                value: selectedArea,
                hintText: AppLocalizations.of(context)!
                    .register_form_work_information_dependency_picker,
                items: filteredAreas,
                itemLabel: (area) =>
                    area.areaName, // Solo devuelve el nombre del área
                onChanged: (area) {
                  setState(() {
                    selectedArea = area;
                  });
                },
              ),
              CustomText(
                text: _dependenciaAlert,
                fontSize: 1.4,
                textColor: Colors.red,
              ),
              SizedBox(height: responsive.dp(2.5)),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: colors.primary),
                      borderRadius: BorderRadius.circular(50.0),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          ListTile(
                            key: const Key('businessDaysTile'),
                            leading: SvgPicture.asset(
                                'assets/icons/business_days.svg',
                                colorFilter: const ColorFilter.mode(
                                  Color(0xFF003087),
                                  BlendMode.srcIn,
                                ),
                                height: 20),
                            title: CustomText(
                              text: AppLocalizations.of(context)!
                                  .register_form_work_information_work_days_text,
                              fontSize: 1.6,
                              textColor: Colors.black,
                            ),
                            trailing: Icon(_isExpanded
                                ? Icons.expand_less
                                : Icons.expand_more),
                            onTap: () {
                              setState(() {
                                _isExpanded = !_isExpanded;
                              });
                            },
                          ),
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 50),
                            child: _isExpanded
                                ? Padding(
                                    padding: const EdgeInsets.all(4),
                                    child: Wrap(
                                      spacing: 5.0,
                                      runSpacing: 8.0,
                                      children: [
                                        for (String day in [
                                          AppLocalizations.of(context)!
                                              .register_form_work_information_days_picker(
                                                  'Mo'),
                                          AppLocalizations.of(context)!
                                              .register_form_work_information_days_picker(
                                                  'Tu'),
                                          AppLocalizations.of(context)!
                                              .register_form_work_information_days_picker(
                                                  'Wed'),
                                          AppLocalizations.of(context)!
                                              .register_form_work_information_days_picker(
                                                  'Thur'),
                                          AppLocalizations.of(context)!
                                              .register_form_work_information_days_picker(
                                                  'Fri'),
                                          AppLocalizations.of(context)!
                                              .register_form_work_information_days_picker(
                                                  'Sat'),
                                          AppLocalizations.of(context)!
                                              .register_form_work_information_days_picker(
                                                  'Sun')
                                        ])
                                          ChoiceChip(
                                            label: Text(day.substring(0,
                                                3)), // Obtener el nombre del día
                                            selected:
                                                _selectedDays.contains(day),
                                            onSelected: (bool selected) {
                                              setState(() {
                                                if (selected) {
                                                  _selectedDays.add(day);
                                                } else {
                                                  _selectedDays.remove(day);
                                                }
                                              });
                                            },
                                            selectedColor: Colors.blue,
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(30.0),
                                            ),
                                            showCheckmark: false,
                                            labelPadding:
                                                const EdgeInsets.symmetric(
                                                    vertical: 1.0,
                                                    horizontal: 8.0),
                                          ),
                                      ],
                                    ),
                                  )
                                : null,
                          ),
                        ],
                      ),
                    ),
                  ),
                  CustomText(
                    text: _workedDaysAlert,
                    fontSize: 1.4,
                    textColor: Colors.red,
                  ),
                ],
              ),
              Column(
                children: [
                  Row(
                    children: [
                      Checkbox(
                        key: const Key('termsCheckbox'),
                        value: _terminos,
                        onChanged: (bool? value) {
                          setState(() {
                            _terminos = value ?? false;
                          });
                        },
                      ),
                      Expanded(
                        child: GestureDetector(
                          key: const Key('termsLink'),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      const TermAndConditions()),
                            );
                          },
                          child: RichText(
                            text: TextSpan(
                              style: GoogleFonts.nunito(
                                fontSize: 16.0,
                                color: Colors.black,
                              ),
                              children: [
                                TextSpan(
                                  text: AppLocalizations.of(context)
                                      ?.register_form_work_information_term_conditions_text,
                                ),
                                TextSpan(
                                  text: AppLocalizations.of(context)
                                      ?.register_form_work_information_term_conditions,
                                  style: const TextStyle(
                                    color: Colors.blue,
                                    decoration: TextDecoration
                                        .underline, // Aplicando el subrayado
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                  CustomText(
                    text: _terminosCondicionesAlert,
                    fontSize: 1.4,
                    textColor: Colors.red,
                  ),
                  Row(
                    children: [
                      Checkbox(
                        key: const Key('personalDataCheckbox'),
                        value: _datosPersonales,
                        onChanged: (bool? value) {
                          setState(() {
                            _datosPersonales = value ?? true;
                          });
                        },
                      ),
                      Expanded(
                        child: GestureDetector(
                          key: const Key('personalDataLink'),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      const ProcessingPersonalData()),
                            );
                          },
                          child: RichText(
                            text: TextSpan(
                              style: GoogleFonts.nunito(
                                fontSize: 16.0,
                                color: const Color.fromARGB(255, 57, 56, 56),
                              ),
                              children: [
                                TextSpan(
                                  text: AppLocalizations.of(context)
                                      ?.register_form_work_information_personal_data_text,
                                ),
                                TextSpan(
                                  text: AppLocalizations.of(context)
                                      ?.register_form_work_information_personal_data,
                                  style: const TextStyle(
                                    color: Colors.blue,
                                    decoration: TextDecoration
                                        .underline, // Aplicando el subrayado
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                  CustomText(
                    text: _tratamientosDatosPersonalesAlert,
                    fontSize: 1.4,
                    textColor: Colors.red,
                  ),
                  const SizedBox(height: 10)
                ],
              ),
            ]),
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
                if (_direccionController.text.trim().isEmpty) {
                  setState(() {
                    _direccionAlert =
                        AppLocalizations.of(context)!.direccionAlert;
                  });
                  isValid = false;
                }
                if (selectedZone == null) {
                  setState(() {
                    _zoneAlert = AppLocalizations.of(context)!.zoneAlert;
                  });
                  isValid = false;
                }
                if (selectedArea == null) {
                  setState(() {
                    _dependenciaAlert =
                        AppLocalizations.of(context)!.dependenciaAlert;
                  });
                  isValid = false;
                }
                if (selectedSede == null) {
                  setState(() {
                    _sedeAlert = AppLocalizations.of(context)!.sedeAlert;
                  });
                  isValid = false;
                }
                if (_terminos == false) {
                  setState(() {
                    _terminosCondicionesAlert =
                        AppLocalizations.of(context)!.terminosCondicionesAlert;
                  });
                  isValid = false;
                }
                if (_datosPersonales == false) {
                  setState(() {
                    _tratamientosDatosPersonalesAlert =
                        AppLocalizations.of(context)!
                            .tratamientosDatosPersonalesAlert;
                  });
                  isValid = false;
                }
                if (_selectedDays.isEmpty) {
                  setState(() {
                    _workedDaysAlert = AppLocalizations.of(context)!
                        .register_form_work_information_error_days_worked;
                  });
                  isValid = false;
                }
                if (isValid) {
                  WorkInformationModel workInformationModel =
                      WorkInformationModel(
                          direccion: _direccion,
                          sedeId: selectedSede!.headquartersId,
                          zoneId: selectedSede!.headquartersZone!.zoneId,
                          dependenciaId: selectedArea!.areaId,
                          worksDays: _selectedDays,
                          estadoId: selectedSede!
                              .headquartersZone!.countryState.stateId,
                          ciudadId: selectedSede!
                              .headquartersZone!.countryState.cities.cityId,
                          terminos: true,
                          datosPersonles: true);
                  widget.firstInformationModel.userId = widget.userId;

                  _submit(workInformationModel);
                }
              },
              icon: Center(
                child: Image.asset(
                  "assets/images/Solid_next_55.png",
                  width: 80,
                  height: 80,
                ),
              ),
            ),
            SizedBox(height: responsive.dp(2)),
          ],
        ),
      ),
    );
  }
}
