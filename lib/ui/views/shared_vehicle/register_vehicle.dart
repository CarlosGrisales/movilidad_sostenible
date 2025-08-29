// ignore_for_file: void_checks, no_leading_underscores_for_local_identifiers, prefer_final_fields, unused_field, unused_local_variable, non_constant_identifier_names, unused_element, use_build_context_synchronously

import 'dart:developer';
import 'package:appimotion_plus/controllers/employees/vehicle_model_controller.dart';
import 'package:appimotion_plus/controllers/manegement/category_controller.dart';
import 'package:appimotion_plus/models/employees/user_profile_model.dart';
import 'package:appimotion_plus/models/manegement/category_model.dart';
import 'package:appimotion_plus/models/employees/vehicle_model.dart';
import 'package:appimotion_plus/ui/widgets/custom_button_form.dart';
import 'package:appimotion_plus/ui/widgets/custom_dropdown.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/ui/widgets/custom_textfield.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_dialogs.dart';
import 'package:appimotion_plus/utils/responsive.dart';
import 'package:flutter/material.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Clase `RegisterVehicle`.
///
/// Este widget permite registrar un vehículo con información básica como modelo, color, placa y número de asientos disponibles.
///
/// ### Características:
/// - Formulario para ingresar los datos del vehículo.
/// - Validación de campos obligatorios.
/// - Selección de color del vehículo mediante un menú desplegable.
/// - Conversión automática de la placa a mayúsculas.
/// - Validación del número de asientos disponibles (entre 1 y 4).
///
/// ### Parámetros:
/// - **`id`**: Identificador del transporte asociado al vehículo.
///
/// ### Ejemplo de uso:
/// ```dart
/// RegisterVehicle(
///   id: "12345",
/// )
/// ```

class RegisterVehicle extends ConsumerStatefulWidget {
  final String id;
  const RegisterVehicle({super.key, required this.id});

  @override
  ConsumerState<RegisterVehicle> createState() => _RegisterVehicleState();
}

class _RegisterVehicleState extends ConsumerState<RegisterVehicle> {
  final _formKeyVehicle = GlobalKey<FormState>();
  final TextEditingController _modelController = TextEditingController();
  final TextEditingController _plateController = TextEditingController();
  final TextEditingController _slotController = TextEditingController();

  String _model = '';
  String _modelAlert = '';
  String _plate = '';
  String _plateAlert = '';
  String _slot = '';
  String _slotAlert = '';
  String _selectorColorAlert = '';
  var _selectedColorController;
  String _selectedVehicleTypeAlert = '';

  late final VehicleController _registerVehicleController;
  late final CategoryController _categoryController;
  List<VehicleTypeModel> _vehicle = [];

  @override
  void initState() {
    super.initState();
    _categoryController = ref.read(categoryControllerProvider);
    _registerVehicleController = ref.read(vehicleControllerProvider);
    _loadCategories();
  }

  Future<void> _loadCategories() async {
    try {
      final vehicleType =
          await _categoryController.vehicleVerifyClaimsController();
      setState(() {
        _vehicle = vehicleType;
      });
    } catch (e) {
      log('Error loading categories: $e');
    }
  }

  Future<void> _submit(VehicleModel vehicleModel) async {
    bool success = await _registerVehicleController.createVehicle(
        vehicleModel: vehicleModel);

    if (success) {
      Navigator.pop(context, success);
    }
  }

  @override
  void dispose() {
    _modelController.dispose();
    _plateController.dispose();
    _slotController.dispose();
    super.dispose();
  }

  final List<String> _colors = [
    'Rojo',
    'Azul',
    'Verde',
    'Negro',
    'Blanco',
    'Gris'
  ];

  final List<String> _colors_english = [
    'Red',
    'Blue',
    'Green',
    'Black',
    'White',
    'Gray'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.of(context).pop(false);
          },
        ),
        title: CustomText(
          text: AppLocalizations.of(context)!.registervehicle,
          fontSize: 2.5,
          isBold: false,
        ),
        foregroundColor: const Color(0xFF003087),
        centerTitle: true,
      ),
      body: formVehicle(),
    );
  }

  Widget formVehicle() {
    final Responsive responsive = Responsive.fromContext(context);

    return SingleChildScrollView(
      child: Center(
        child: Container(
          padding: EdgeInsets.all(responsive.wp(5)),
          child: Form(
            key: _formKeyVehicle,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomTextField(
                  label: AppLocalizations.of(context)!.vehiclemodel,
                  labelColor: const Color.fromARGB(255, 57, 56, 56),
                  keyboardType: TextInputType.text,
                  obscureText: false,
                  hintText: "Ej. Toyota Corolla",
                  controller: _modelController,
                  showAsterisk: true,
                  onChanged: (text) {
                    setState(() {
                      _model = text;
                      _modelAlert = '';
                    });
                  },
                ),
                CustomText(
                  text: _modelAlert,
                  fontSize: 1.4,
                  textColor: Colors.red,
                ),
                const SizedBox(height: 20),
                CustomDropdown<String>(
                  hintText: AppLocalizations.of(context)!.vehiclecolor,
                  value: _selectedColorController,
                  items: AppLocalizations.of(context)!.registervehicle ==
                          "Register Vehicle"
                      ? _colors_english
                      : _colors,
                  onChanged: (newValue) {
                    setState(() {
                      _selectedColorController = newValue;
                      _selectorColorAlert = "";
                    });
                  },
                ),
                CustomText(
                  text: _selectorColorAlert,
                  fontSize: 1.4,
                  textColor: Colors.red,
                ),
                const SizedBox(height: 20),
                CustomTextField(
                  label: AppLocalizations.of(context)!.licenseplate,
                  labelColor: const Color.fromARGB(255, 57, 56, 56),
                  keyboardType: TextInputType.text,
                  obscureText: false,
                  hintText: "Ej. XYZ1234",
                  controller: _plateController,
                  showAsterisk: true,
                  onChanged: (text) {
                    setState(() {
                      _plateController.value = _plateController.value.copyWith(
                        text: text.toUpperCase(), // Convertir a mayúsculas
                        selection: TextSelection.collapsed(offset: text.length),
                      );
                      _plate = text.toUpperCase();
                      _plateAlert = '';
                    });
                  },
                ),
                CustomText(
                  text: _plateAlert,
                  fontSize: 1.4,
                  textColor: Colors.red,
                ),
                const SizedBox(height: 20),
                CustomTextField(
                  label: AppLocalizations.of(context)!.availableslots,
                  labelColor: const Color.fromARGB(255, 57, 56, 56),
                  keyboardType: TextInputType.text,
                  obscureText: false,
                  hintText: "Ej. 3",
                  controller: _slotController,
                  showAsterisk: true,
                  onChanged: (text) {
                    setState(() {
                      _slot = text;
                      _slotAlert = '';
                    });
                  },
                ),
                CustomText(
                  text: _slotAlert,
                  fontSize: 1.4,
                  textColor: Colors.red,
                ),
                const SizedBox(height: 40),
                Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 35, horizontal: 10),
                    child: Align(
                        alignment: Alignment.center,
                        child: CustomButtonForm(
                          buttonText:
                              AppLocalizations.of(context)!.registervehicle,
                          onPressed: () async {
                            bool isValid = true;

                            if (_modelController.text.trim().isEmpty) {
                              setState(() {
                                _modelAlert = AppLocalizations.of(context)!
                                    .emptyTextFieldModel;
                              });
                              isValid = false;
                            }

                            if (_plateController.text.trim().isEmpty) {
                              setState(() {
                                _plateAlert = AppLocalizations.of(context)!
                                    .emptyTextFieldPlate;
                              });
                              isValid = false;
                            }
                            if (_slotController.text.trim().isEmpty) {
                              setState(() {
                                _slotAlert = AppLocalizations.of(context)!
                                    .emptyTextFieldSlots;
                              });
                              isValid = false;
                            } else {
                              int? slots = int.tryParse(_slotController.text);
                              if (slots == null || slots <= 0 || slots > 4) {
                                setState(() {
                                  _slotAlert = AppLocalizations.of(context)!
                                      .errorInSeats;
                                });
                                isValid = false;
                              }
                            }

                            if (_selectedColorController == null) {
                              setState(() {
                                _selectorColorAlert =
                                    AppLocalizations.of(context)!
                                        .emptyPickerColor;
                              });
                              isValid = false;
                            }

                            try {
                              int nume = int.parse(_slotController.text);
                            } catch (e) {
                              CustomDialogs(context: context).errorAlert(
                                  title: "!Ups¡",
                                  description: AppLocalizations.of(context)!
                                      .errorAlertRegisterVehicle);
                              isValid = false;
                            }

                            if (isValid) {
                              VehicleModel vehicleModel = VehicleModel(
                                  brand: _modelController.text,
                                  color: _selectedColorController.toString(),
                                  plate: _plateController.text,
                                  numberOfSeats:
                                      int.parse(_slotController.text),
                                  usualTransportation: UsualTransportation(
                                      transportationId: widget.id,
                                      transportationName: ''));
                              await _submit(vehicleModel);
                            }
                          },
                          colorText: Colors.white,
                          colorButton: const Color.fromARGB(255, 0, 48, 135),
                          fontSize: 18,
                        )),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
