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
import 'package:appimotion_plus/utils/responsive.dart';
import 'package:flutter/material.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Clase `UpdateVehicle`.
///
/// Este widget permite al usuario actualizar la información de un vehículo registrado.
///
/// ### Características:
/// - Permite modificar el modelo, color, placa y número de asientos del vehículo.
/// - Valida los campos antes de enviar la actualización.
/// - Carga dinámicamente las categorías de vehículos disponibles.
/// - Integra un formulario con campos personalizados y validaciones.
///
/// ### Parámetros:
/// - **`vehicleModelUpdate`**: Modelo del vehículo que se desea actualizar.
///
/// ### Ejemplo de uso:
/// ```dart
/// UpdateVehicle(
///   vehicleModelUpdate: vehicleModel,
/// )
/// ```

class UpdateVehicle extends ConsumerStatefulWidget {
  final VehicleModel vehicleModelUpdate;
  const UpdateVehicle({super.key, required this.vehicleModelUpdate});

  @override
  ConsumerState<UpdateVehicle> createState() => _UpdateVehicle();
}

class _UpdateVehicle extends ConsumerState<UpdateVehicle> {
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
  String _selectedVehicleId = '';

  late final VehicleController _registerVehicleController;
  late final CategoryController _categoryController;
  List<VehicleTypeModel> _vehicle = [];

  @override
  void initState() {
    super.initState();
    _categoryController = ref.watch(categoryControllerProvider);
    _registerVehicleController = ref.watch(vehicleControllerProvider);
    _initializeToken();
  }

  Future<void> _initializeToken() async {
    _modelController.text = widget.vehicleModelUpdate.brand;
    _plateController.text = widget.vehicleModelUpdate.plate;
    _slotController.text = widget.vehicleModelUpdate.numberOfSeats.toString();
    _selectedColorController = widget.vehicleModelUpdate.color.toString();
    _selectedVehicleId =
        widget.vehicleModelUpdate.usualTransportation.transportationId;
    await _loadCategories();
  }

  Future<void> _loadCategories() async {
    try {
      final List<VehicleTypeModel> vehicleType =
          await _categoryController.vehicleVerifyClaimsController();
      setState(() {
        _vehicle = vehicleType;
      });
    } catch (e) {
      log('Error loading categories: $e');
    }
  }

  Future<void> _submitUpdate(VehicleModel vehicleModel) async {
    bool success = await _registerVehicleController.updateVehicle(
      vehicleModel,
    );
    if (success) {
      Navigator.pop(context, success);
    }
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
          text: AppLocalizations.of(context)!.update_vehicle_title_text,
          fontSize: 2.5,
          isBold: false,
        ),
        centerTitle: true,
        foregroundColor: const Color(0xFF003087),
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
                      _plate = text;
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
                              AppLocalizations.of(context)!.vehiclemodification,
                          onPressed: () async {
                            bool isValid = true;

                            if (_modelController.text.trim().isEmpty) {
                              setState(() {
                                _modelAlert = 'Por favor introduce un modelo';
                              });
                              isValid = false;
                            }

                            if (_plateController.text.trim().isEmpty) {
                              setState(() {
                                _plateAlert = 'Por favor introduce su placa';
                              });
                              isValid = false;
                            }

                            if (_slotController.text.trim().isEmpty) {
                              setState(() {
                                _slotAlert =
                                    'Por favor introduce los cupos disponibles';
                              });
                              isValid = false;
                            }

                            if (_selectedColorController == null) {
                              setState(() {
                                _selectorColorAlert =
                                    'Por favor seleccione el color del vehiculo';
                              });
                              isValid = false;
                            }

                            String? vehicleId = _selectedVehicleId.isNotEmpty
                                ? _selectedVehicleId
                                : null;

                            VehicleModel model = VehicleModel(
                                vehicleId: widget.vehicleModelUpdate.vehicleId
                                    .toString(),
                                brand: _modelController.text,
                                color: _selectedColorController.toString(),
                                plate: _plateController.text,
                                numberOfSeats: int.parse(_slotController.text),
                                usualTransportation: UsualTransportation(
                                    transportationId: vehicleId ?? '',
                                    transportationName: ''));

                            await _submitUpdate(model);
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
