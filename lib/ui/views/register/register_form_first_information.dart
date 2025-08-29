import 'package:appimotion_plus/config/routers/app_router.dart';
import 'package:appimotion_plus/controllers/controllers.dart';
import 'package:appimotion_plus/models/manegement/gender_model.dart';
import 'package:appimotion_plus/models/super_admin/telephoneprefix_model.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_dialogs.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_progress_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart' show SvgPicture;
import 'package:intl/intl.dart';
import '../../../utils/responsive.dart';
import '../../widgets/custom_dropdown.dart';
import '../../widgets/custom_text_style.dart';
import '../../widgets/custom_textfield.dart';
import '../../widgets/custom_textfield_with_svg_icon.dart';

/// Clase `RegisterFirstInformation`.
///
/// Este widget muestra un formulario para que el usuario ingrese su información personal inicial durante el proceso de registro.
///
/// ### Características:
/// - Permite al usuario ingresar su nombre, apellido, fecha de nacimiento, prefijo telefónico, número de teléfono y género.
/// - Valida los campos ingresados, mostrando mensajes de error si son inválidos o están vacíos.
/// - Recupera datos de prefijos y géneros desde un controlador.
/// - Navega a la siguiente pantalla de registro si los datos son válidos.
///
/// ### Métodos principales:
/// - **`initState`**: Inicializa los controladores y carga los datos necesarios.
/// - **`_loadData`**: Recupera los datos de prefijos y géneros desde el controlador.
/// - **`_submit`**: Valida el formulario y envía los datos al controlador.
/// - **`build`**: Construye la interfaz de usuario del formulario.
///
/// ### Parámetros:
/// - **`email`**: Correo electrónico del usuario proporcionado en la pantalla anterior.
class RegisterFirstInformation extends ConsumerStatefulWidget {
  final String email;

  const RegisterFirstInformation({super.key, required this.email});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _RegisterFirstInformationState();
}

class _RegisterFirstInformationState
    extends ConsumerState<RegisterFirstInformation> {
  PrefixModel? selectedPrefix;
  GenderModel? selectedGender;
  final List<PrefixModel> _prefixData = [];
  final List<GenderModel> _genderData = [];
  final GlobalKey<FormState> _formKey = GlobalKey();
  final TextEditingController _nameController = TextEditingController(text: "");
  final TextEditingController _lastNameController =
      TextEditingController(text: "");
  final TextEditingController _phoneController =
      TextEditingController(text: "");
  final TextEditingController _birthDateController =
      TextEditingController(text: "");
  late final RegisterUserController _registerController;

  String _name = '';
  String _lastName = '';
  String _phone = '';
  String _nameAlert = '';
  String _lastNameAlert = '';
  String _birthDateAlert = '';
  String _phoneAlert = '';
  String _generoAlert = '';
  String _prefixAlert = '';
  String selectedGenderId = '';
  String? selectedPrefixId = '';
  String selectedGenderUrlIcon = '';
  bool isOk = true;
  late bool obscureText = false;
  late final Function(DateTime) onDateSelected;
  late final CustomDialogs _customDialogs;
  late final CustomProgressDialog _customProgressDialog;
  late final CustomNavigator _customNavigator;
  late final AppLocalizations _appLocalizations;

  @override
  void initState() {
    super.initState();
    _registerController = ref.read(registerUserControllerProvider);
    _customDialogs = CustomDialogs(context: context);
    _customNavigator = CustomNavigator(context);
    _customProgressDialog = CustomProgressDialog(context: context);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _appLocalizations = AppLocalizations.of(context)!;
      _loadData();
    });
  }

  void _loadData() async {
    try {
      _customProgressDialog.show();
      final prefix = await ref
          .read(superAdminControllerProvider)
          .prefixVerificationController();
      final gender =
          await ref.read(superAdminControllerProvider).genderVerifyController();
      _customProgressDialog.dissmiss();
      setState(() {
        _prefixData.clear();
        _genderData.clear();
        _prefixData.addAll(prefix);
        _genderData.addAll(gender);
      });
    } catch (e) {
      _customProgressDialog.dissmiss();
      _customDialogs.errorAlert(
          title: "¡Ups!", description: _appLocalizations.somethingWentWrong);
    }
  }

  void _submit(FirstInformationModel firstInformationModel) async {
    final isOk = _formKey.currentState!.validate();
    if (!isOk) return;

    final clientData = await _registerController.clientIdVerifyController(
      email: widget.email,
    );

    if (clientData != null) {
      final String clientId = clientData['clientId']!;
      final String userId = clientData['userId']!;
      _customNavigator.push(
        RegisterWorkInformation(
            clienteId: clientId,
            firstInformationModel: firstInformationModel,
            userId: userId,
            email: widget.email),
      );
    } else {
      _customDialogs.errorAlert(
        title: "¡Ups!",
        description: _appLocalizations.somethingWentWrong,
      );
      return;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    _birthDateController.dispose();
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
                Color(0xFF003087),
                BlendMode.srcIn,
              ),
              height: 20,
            ),
            onPressed: Navigator.of(context).pop,
          ),
          title: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.circle_rounded,
                color: Color(0xFF003087),
                size: 14,
              ),
              SizedBox(width: responsive.dp(1)),
              const Icon(
                Icons.circle_outlined,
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
        body: formRegistrInit());
  }

  Widget formRegistrInit() {
    final Responsive responsive = Responsive.fromContext(context);

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  SizedBox(height: responsive.dp(4)),
                  CustomTextField(
                    key: const Key('nameField'),
                    showAsterisk: true,
                    label: AppLocalizations.of(context)!.givenNames,
                    keyboardType: TextInputType.name,
                    hintText: "Jose",
                    labelColor: const Color.fromARGB(255, 57, 56, 56),
                    obscureText: false,
                    controller: _nameController,
                    onChanged: (text) {
                      setState(() {
                        _name = text;
                        _nameAlert = '';
                      });
                    },
                  ),
                  CustomText(
                    text: _nameAlert,
                    fontSize: 1.4,
                    textColor: Colors.red,
                  ),
                  SizedBox(height: responsive.dp(1)),
                  CustomTextField(
                    key: const Key('lastNameField'),
                    showAsterisk: true,
                    label: AppLocalizations.of(context)!
                        .lastName, // comentario ejemplo
                    keyboardType: TextInputType.name,
                    hintText: "Hernandez",
                    labelColor: const Color.fromARGB(255, 57, 56, 56),
                    obscureText: false,
                    controller: _lastNameController,
                    onChanged: (text) {
                      setState(() {
                        _lastName = text;
                        _lastNameAlert = '';
                      });
                    },
                  ),
                  CustomText(
                    text: _lastNameAlert,
                    fontSize: 1.4,
                    textColor: Colors.red,
                  ),
                  SizedBox(height: responsive.dp(1)),
                  CustomTextFieldSvgIcon(
                    key: const Key('birthDateField'),
                    iconColor: const Color(0xFF003087),
                    showAsterisk: true,
                    label: AppLocalizations.of(context)!.dateBirth,
                    keyboardType: TextInputType.name,
                    hintText: "10/10/2023",
                    labelColor: const Color.fromARGB(255, 57, 56, 56),
                    obscureText: false,
                    iconData: 'assets/icons/Calendar.svg',
                    action: () {
                      DateTime currentDate = DateTime.now();
                      DateTime minDate = DateTime(currentDate.year - 16,
                          currentDate.month, currentDate.day);

                      showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(1900),
                        lastDate: DateTime.now(),
                      ).then((selectedDate) {
                        // Llamar a la función de callback cuando se seleccione una fecha
                        if (selectedDate != null) {
                          if (selectedDate.isBefore(minDate)) {
                            // La fecha seleccionada es válida (al menos 16 años atrás)
                            _birthDateController.text = DateFormat('dd/MM/yyyy')
                                .format(selectedDate)
                                .split('/')
                                .map((e) => e.padLeft(2, '0'))
                                .join('/');
                            setState(() {
                              _birthDateAlert =
                                  ''; // Limpiar el mensaje de alerta si la fecha es válida
                            });
                          } else {
                            // La fecha seleccionada no es válida
                            setState(() {
                              _birthDateAlert =
                                  AppLocalizations.of(context)!.yearsold;
                            });
                          }
                        }
                      });
                    },
                    controller: _birthDateController,
                    onChanged: (text) {
                      setState(() {
                        _birthDateAlert = '';
                      });
                    },
                  ),
                  CustomText(
                    text: _birthDateAlert,
                    fontSize: 1.4,
                    textColor: Colors.red,
                  ),
                  SizedBox(height: responsive.dp(1)),
                  Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: SizedBox(
                          height: 100,
                          child: Column(
                            children: [
                              const Padding(
                                padding: EdgeInsets.only(
                                    bottom: 1, right: 120, top: 22),
                                child: CustomText(
                                  text: "",
                                  fontSize: 1.6,
                                  textColor: Color.fromARGB(255, 57, 56, 56),
                                ),
                              ),
                              Expanded(
                                child: CustomDropdown<PrefixModel>(
                                  value: selectedPrefix,
                                  hintText: 'Selec...',
                                  items: _prefixData,
                                  itemLabel: (prefixId) =>
                                      prefixId.prefix ?? '',
                                  onChanged: (prefixId) {
                                    setState(() {
                                      selectedPrefix = prefixId;
                                      selectedPrefixId = prefixId?.prefix;
                                    });
                                  },
                                ),
                              ),
                              CustomText(
                                text: _prefixAlert,
                                fontSize: 1.4,
                                textColor: Colors.red,
                              ),
                            ],
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: CustomTextField(
                            key: const Key('phoneField'),
                            showAsterisk: true,
                            label: AppLocalizations.of(context)!.cellphone,
                            keyboardType: TextInputType.number,
                            hintText: "",
                            labelColor: const Color.fromARGB(255, 57, 56, 56),
                            obscureText: false,
                            controller: _phoneController,
                            onChanged: (text) {
                              setState(() {
                                _phone = text;
                                _phoneAlert = '';
                              });
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                  CustomText(
                    text: _phoneAlert,
                    fontSize: 1.4,
                    textColor: Colors.red,
                  ),
                  SizedBox(height: responsive.dp(1)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: CustomText(
                      showAsterisk: true,
                      text: AppLocalizations.of(context)!
                          .register_form_first_information_gender_text,
                      fontSize: 1.6,
                      textColor: const Color.fromARGB(255, 57, 56, 56),
                    ),
                  ),
                  SizedBox(height: responsive.dp(0.5)),
                  CustomDropdown<GenderModel>(
                    value: selectedGender,
                    hintText: AppLocalizations.of(context)!
                        .register_form_first_information_gender_picker,
                    items: _genderData,
                    itemLabel: (gender) => gender.name ?? '',
                    onChanged: (gender) {
                      setState(() {
                        selectedGender = gender;
                      });
                    },
                  ),
                  CustomText(
                    text: _generoAlert,
                    fontSize: 1.4,
                    textColor: Colors.red,
                  ),
                ]),
                CustomText(
                  text: AppLocalizations.of(context)!.fieldswith,
                  fontSize: 1.4,
                  textColor: Colors.black,
                ),
                SizedBox(height: responsive.dp(3.5)),
                IconButton(
                  key: const Key('submitButton'),
                  onPressed: () {
                    bool isValid = true;
                    if (_nameController.text.trim().isEmpty) {
                      setState(() {
                        _nameAlert =
                            AppLocalizations.of(context)!.pleaseGivenNames;
                      });
                      isValid = false;
                    }
                    if (_lastNameController.text.trim().isEmpty) {
                      setState(() {
                        _lastNameAlert =
                            AppLocalizations.of(context)!.pleaseLastName;
                      });
                      isValid = false;
                    }
                    if (_birthDateController.text.trim().isEmpty) {
                      setState(() {
                        _birthDateAlert =
                            AppLocalizations.of(context)!.pleaseBirthDate;
                      });
                      isValid = false;
                    } else {
                      // Dividir la cadena de fecha en componentes de día, mes y año
                      final dateParts = _birthDateController.text.split('/');
                      if (dateParts.length == 3) {
                        // Obtener día, mes y año como enteros
                        final day = int.tryParse(dateParts[0]);
                        final month = int.tryParse(dateParts[1]);
                        final year = int.tryParse(dateParts[2]);

                        if (day != null && month != null && year != null) {
                          // Construir un objeto DateTime
                          final selectedDate = DateTime(year, month, day);

                          // Calcular la fecha límite inferior (15 años atrás)
                          final minDate = DateTime.now()
                              .subtract(const Duration(days: 15 * 365));

                          // Calcular la fecha límite superior (70 años atrás)
                          final maxDate = DateTime.now()
                              .subtract(const Duration(days: 70 * 365));

                          // Validar si la fecha seleccionada está dentro del rango deseado
                          if (selectedDate.isAfter(minDate) ||
                              selectedDate.isBefore(maxDate)) {
                            setState(() {
                              _birthDateAlert =
                                  AppLocalizations.of(context)!.birthdatealert;
                            });
                            isValid = false;
                          }
                        }
                      } else {
                        // La cadena de fecha no tiene el formato esperado
                        setState(() {
                          _birthDateAlert =
                              AppLocalizations.of(context)!.birthdatealert2;
                        });
                        isValid = false;
                      }
                    }

                    if (_phoneController.text.trim().isEmpty) {
                      setState(() {
                        _phoneAlert =
                            AppLocalizations.of(context)!.pleaseCellphone;
                      });
                      isValid = false;
                    }
                    if (selectedGender == null) {
                      setState(() {
                        _generoAlert =
                            AppLocalizations.of(context)!.pleaseGender;
                      });
                      isValid = false;
                    }
                    if (selectedPrefix == null) {
                      setState(() {
                        _prefixAlert =
                            AppLocalizations.of(context)!.pleasePrefix;
                      });
                      isValid = false;
                    }

                    if (isValid) {
                      FirstInformationModel firstInformationModel =
                          FirstInformationModel(
                        userId: '',
                        name: _name,
                        lastName: _lastName,
                        birthDate: _birthDateController.text,
                        prefix: selectedPrefixId ?? '',
                        phone: _phone,
                        genderId: selectedGender!.id.toString(),
                      );

                      _submit(firstInformationModel);
                      // _firstInformationModel.userId = '';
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
        ),
      ),
    );
  }
}
