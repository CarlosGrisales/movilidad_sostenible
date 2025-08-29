import 'package:appimotion_plus/controllers/employees/user_controller.dart';
import 'package:appimotion_plus/controllers/manegement/headquarter_controller.dart';
import 'package:appimotion_plus/controllers/super_admin/super_admin_controller.dart';
import 'package:appimotion_plus/models/employees/user_profile_model.dart';
import 'package:appimotion_plus/models/manegement/final_register_model.dart';
import 'package:appimotion_plus/models/manegement/gender_model.dart';
import 'package:appimotion_plus/models/manegement/headquarter_model.dart';
import 'package:appimotion_plus/models/super_admin/telephoneprefix_model.dart';
import 'package:appimotion_plus/ui/widgets/custom_dropdown.dart';
import 'package:appimotion_plus/ui/widgets/custom_icon_button_img.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/ui/widgets/custom_textfield.dart';
import 'package:appimotion_plus/ui/widgets/custom_textfield_with_svg_icon.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_dialogs.dart';
import 'package:appimotion_plus/utils/responsive.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

/// Clase `Profile`.
///
/// Este widget permite al usuario visualizar y editar su información personal, como nombre, apellido, número de teléfono, prefijo telefónico, fecha de nacimiento y género.
///
/// ### Características:
/// - Inicializa los datos del formulario con información proporcionada.
/// - Permite seleccionar prefijo telefónico y género mediante dropdowns.
/// - Valida los campos obligatorios antes de enviar la información.
/// - Integra un controlador para actualizar el perfil del usuario.
///
/// ### Métodos principales:
/// - **`initState`**: Inicializa los controladores y los datos del formulario.
/// - **`build`**: Construye la interfaz de usuario con un formulario dinámico.
///
/// ### Parámetros:
/// - **`futurePrefix`**: Futuro que devuelve la lista de prefijos telefónicos disponibles.
/// - **`futureGender`**: Futuro que devuelve la lista de géneros disponibles.
/// - **`userName`**: Nombre del usuario.
/// - **`userLastname`**: Apellido del usuario.
/// - **`telephoneNumber`**: Número de teléfono del usuario.
/// - **`telephonePrefix`**: Prefijo telefónico del usuario.
/// - **`birthDate`**: Fecha de nacimiento del usuario.
/// - **`genero`**: Género del usuario.
class EditProfileView extends ConsumerStatefulWidget {
  final UserProfile? perfilData;

  const EditProfileView({super.key, required this.perfilData});

  @override
  ConsumerState<EditProfileView> createState() => _ProfileState();
}

class _ProfileState extends ConsumerState<EditProfileView> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _birthDateController = TextEditingController();
  final TextEditingController _direccionController = TextEditingController();

  PrefixModel? selectedPrefix;
  GenderModel? selectedGender;
  HeadquartersModel? selectedHeadquarter;
  AreaModel? selectedArea;
  CityModel? selectedZone;

  final List<PrefixModel> _prefixData = [];
  final List<GenderModel> _genderData = [];
  final List<HeadquartersModel> _headquartersData = [];
  List<AreaModel> _areasData = [];
  List<dynamic> _zonesData = [];

  /// Estado del contenedor expandible.
  bool _isExpanded = false;

  /// Lista de días seleccionados.
  final List<String> _selectedDays = [];
  final String _workedDaysAlert = '';

  /// Controlador para manejar la actualización del perfil.
  late final RegisterUserController _registerController;
  late final CustomDialogs _customDialogs;

  @override
  void initState() {
    super.initState();
    _customDialogs = CustomDialogs(context: context);
    _registerController = ref.read(registerUserControllerProvider);
    // Inicializar controladores con datos del perfil
    _nameController.text = widget.perfilData?.userName ?? '';
    _lastNameController.text = widget.perfilData?.userLastname ?? '';
    _phoneController.text = widget.perfilData?.telephoneNumber ?? '';
    _birthDateController.text = widget.perfilData?.birthDate ?? '';
    _direccionController.text = widget.perfilData?.address ?? '';
    _selectedDays
        .addAll(widget.perfilData!.daysWorkWeek.map((day) => day.toString()));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadData();
  }

  @override
  void dispose() {
    // Limpiar controladores para liberar memoria
    _nameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    _birthDateController.dispose();
    _direccionController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    try {
      final prefix = await ref
          .read(superAdminControllerProvider)
          .prefixVerificationController();
      final gender =
          await ref.read(superAdminControllerProvider).genderVerifyController();

      final headquarterData = await ref
          .read(headquarterControllerProvider)
          .headquarterVerifyController(
              clientId: widget.perfilData!.client.clientId);

      setState(() {
        _prefixData.clear();
        _genderData.clear();
        _headquartersData.clear();
        _areasData.clear();
        _zonesData.clear();
        _prefixData.addAll(prefix);
        _genderData.addAll(gender);
        _headquartersData.addAll(headquarterData);
        // Extraer las ciudades de las zonas y agregarlas a _zonesData
      });

      // Inicializar valores de los dropdowns
      selectedPrefix = _prefixData.firstWhere(
        (prefix) => prefix.prefix == widget.perfilData?.telephonePrefix,
        orElse: () => const PrefixModel(
            prefix: '', country: '', id: ''), // Provide a default instance
      );
      selectedGender = _genderData.firstWhere(
        (gender) => gender.id == widget.perfilData?.genderUser.genderUserId,
        orElse: () =>
            GenderModel('', '', '', null), // Provide a default instance
      );
      selectedHeadquarter = _headquartersData.firstWhere(
        (headquarters) =>
            headquarters.headquartersId ==
            widget.perfilData?.clientHeadquarters.headquartersId,
        orElse: () => HeadquartersModel(
            headquartersId: '', headquartersName: '', areas: []),
      );
      ///////////
      //Selecciona sede por nombre
      final sede = headquarterData.firstWhere(
        (sede) =>
            sede.headquartersName ==
            widget.perfilData?.clientHeadquarters.headquartersName,
        orElse: () => HeadquartersModel.empty(),
      );

      if (sede.headquartersId.isEmpty) return;

      final zonas = sede.headquartersZone?.countryState.cities ?? [];
      final zonasFiltradas = zonas is CityModel
          ? [zonas] // Si es un único objeto, conviértelo en una lista
          : zonas is Iterable<CityModel>
              ? List<CityModel>.from(
                  zonas) // Si ya es una lista, úsala directamente
              : [];
      final areasFiltradas = sede.areas;

      final zonaSeleccionada = zonasFiltradas.firstWhere(
        (zona) =>
            zonas == widget.perfilData?.clientHeadquarters.headquartersZone,
        orElse: () => CityModel.empty(),
      );

      final areaSeleccionada = areasFiltradas.firstWhere(
        (area) =>
            area.areaName ==
            widget.perfilData?.clientHeadquarters.areas[0].areaName,
        orElse: () => AreaModel.empty(),
      );

      setState(() {
        selectedHeadquarter = sede;
        _zonesData = zonasFiltradas;
        selectedZone =
            zonaSeleccionada.cityId.isEmpty ? null : zonaSeleccionada;

        _areasData = areasFiltradas;
        selectedArea =
            areaSeleccionada.areaId.isEmpty ? null : areaSeleccionada;
      });
    } catch (e) {
      debugPrint('Error al inicializar los datos de la sede: $e');
    }
  }

  void _submitForm() {
    if (_formKey.currentState?.validate() ?? false) {
      try {
        // Comparar valores seleccionados con los originales
        final direccion = _direccionController.text.isNotEmpty
            ? _direccionController.text
            : widget.perfilData?.address ?? '';

        final sedeId = selectedHeadquarter?.headquartersId !=
                widget.perfilData?.clientHeadquarters.headquartersId
            ? selectedHeadquarter?.headquartersId ?? ''
            : widget.perfilData?.clientHeadquarters.headquartersId ?? '';

        final zoneId = selectedZone?.cityId !=
                widget.perfilData?.clientHeadquarters.headquartersZone
                    ?.countryState.cities.cityId
            ? selectedZone?.cityId ?? ''
            : widget.perfilData?.clientHeadquarters.headquartersZone
                    ?.countryState.cities.cityId ??
                '';

        final dependenciaId = selectedArea?.areaId !=
                widget.perfilData?.clientHeadquarters.areas[0].areaId
            ? selectedArea?.areaId ?? ''
            : widget.perfilData?.clientHeadquarters.areas[0].areaId ?? '';

        final worksDays = _selectedDays.isNotEmpty
            ? _selectedDays
            : widget.perfilData?.daysWorkWeek ?? [];

        // Crear el modelo actualizado
        WorkInformationModel workInformationModel = WorkInformationModel(
          direccion: direccion,
          sedeId: sedeId,
          zoneId: zoneId,
          dependenciaId: dependenciaId,
          worksDays: worksDays,

          //revisar este id
          estadoId: selectedZone?.cityId ??
              widget.perfilData?.clientHeadquarters.headquartersZone
                  ?.countryState.stateId ??
              '',
          ciudadId: selectedZone?.cityId ??
              widget.perfilData?.clientHeadquarters.headquartersZone
                  ?.countryState.cities.cityId ??
              '',
          terminos: true,
          datosPersonles: true,
        );

        // Crear el modelo de información personal
        FirstInformationModel firstInformationModel = FirstInformationModel(
          userId: widget.perfilData?.id ?? '',
          name: _nameController.text.isNotEmpty
              ? _nameController.text
              : widget.perfilData?.userName ?? '',
          lastName: _lastNameController.text.isNotEmpty
              ? _lastNameController.text
              : widget.perfilData?.userLastname ?? '',
          birthDate: _birthDateController.text.isNotEmpty
              ? _birthDateController.text
              : widget.perfilData?.birthDate ?? '',
          prefix: selectedPrefix?.prefix ??
              widget.perfilData?.telephonePrefix ??
              '',
          phone: _phoneController.text.isNotEmpty
              ? _phoneController.text
              : widget.perfilData?.telephoneNumber ?? '',
          genderId: selectedGender?.id ??
              widget.perfilData?.genderUser.genderUserId ??
              '',
        );

        // Enviar los datos al backend
        _registerController.updateUserProfileController(
          workInformation: workInformationModel,
          firstInformation: firstInformationModel,
          dependency: selectedArea?.areaName ??
              widget.perfilData?.clientHeadquarters.areas[0].areaName ??
              '',
          userId: widget.perfilData!.id,
        );
      } catch (e) {
        _customDialogs.errorAlert(title: "Error al guardar los datos");
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final Responsive responsive = Responsive.fromContext(context);
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 2,
        toolbarHeight: responsive.dp(15),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(20),
            bottomRight: Radius.circular(20),
          ),
        ),
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Color(0xFF003087),
            size: 24,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          children: [
            CustomText(
              text: AppLocalizations.of(context)!.editprofile,
              fontSize: 2.4,
              isBold: true,
              textColor: const Color(0xFF003087),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: responsive.dp(0.8)),
            CustomText(
              text: widget.perfilData?.userName ?? "Sin dato",
              fontSize: 1.7,
              isBold: true,
              textColor: const Color(0xFF003087),
              textAlign: TextAlign.center,
            ),
            CustomText(
              text: widget.perfilData?.clientHeadquarters.areas[0].areaName ??
                  "Sin dato",
              fontSize: 1.5,
              isBold: true,
              textColor: Colors.grey,
              textAlign: TextAlign.center,
            ),
          ],
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const CustomIconButtonImg(
              size: 65,
              onPressed: null,
              svgPath: 'assets/icons/Line_edit_40.svg',
            ),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Center(
            child: Container(
              constraints: BoxConstraints(
                maxWidth: responsive.isTablet ? 430 : 360,
              ),
              child: Form(
                key: _formKey,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: responsive.dp(4)),
                    _buildTextField(
                      controller: _nameController,
                      label: AppLocalizations.of(context)!.givenNames,
                      hintText: "Jose",
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return AppLocalizations.of(context)!.pleaseGivenNames;
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: responsive.dp(2)),
                    _buildTextField(
                      controller: _lastNameController,
                      label: AppLocalizations.of(context)!.lastName,
                      hintText: "Hernandez",
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return AppLocalizations.of(context)!.pleaseLastName;
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: responsive.dp(2)),
                    _buildDateField(
                      controller: _birthDateController,
                      label: AppLocalizations.of(context)!.dateBirth,
                      onDateSelected: (selectedDate) {
                        _birthDateController.text =
                            DateFormat('dd/MM/yyyy').format(selectedDate);
                      },
                    ),
                    SizedBox(height: responsive.dp(2)),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment
                          .start, // Asegura alineación superior
                      children: [
                        Expanded(
                          flex: 1,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              SizedBox(
                                  height:
                                      responsive.dp(3)), // Espaciado superior
                              CustomDropdown<PrefixModel>(
                                value: selectedPrefix,
                                hintText: 'Selec...',
                                items: _prefixData,
                                itemLabel: (prefix) => prefix.prefix ?? '',
                                onChanged: (prefix) {
                                  setState(() {
                                    selectedPrefix = prefix;
                                  });
                                },
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                            width: responsive
                                .dp(2)), // Espaciado horizontal entre columnas
                        Expanded(
                          flex: 2,
                          child: _buildTextField(
                            controller: _phoneController,
                            label: AppLocalizations.of(context)!.cellphone,
                            hintText: "",
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return AppLocalizations.of(context)!
                                    .pleaseCellphone;
                              }
                              return null;
                            },
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: responsive.dp(2)),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: CustomText(
                        showAsterisk: true,
                        text: AppLocalizations.of(context)!
                            .register_form_first_information_gender_text,
                        fontSize: 1.6,
                        textColor: Colors.black87,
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
                    SizedBox(height: responsive.dp(2)),
                    _buildTextField(
                      controller: _direccionController,
                      label: AppLocalizations.of(context)!.address,
                      hintText: "",
                      keyboardType: TextInputType.text,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return AppLocalizations.of(context)!.direccionAlert;
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: responsive.dp(2)),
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
                      value: selectedHeadquarter,
                      hintText: AppLocalizations.of(context)!
                          .register_form_work_information_headquarter_picker,
                      items: _headquartersData,
                      itemLabel: (sede) => sede.headquartersName,
                      onChanged: (sede) {
                        setState(() {
                          // Ensure selectedZone is assigned a valid CityModel or null
                          selectedZone =
                              sede?.headquartersZone?.countryState.cities;
                          selectedZone = null;
                          selectedArea = null;
                          if (sede != null) {
                            // Filtrar las áreas y zonas correspondientes a la sede seleccionada
                            _areasData = sede.areas;
                            _zonesData = [
                              sede.headquartersZone!.countryState.cities
                            ];
                          } else {
                            // Si sede es null, vaciar las listas filtradas
                            _areasData = [];
                            _zonesData = [];
                          }
                        });
                      },
                    ),
                    SizedBox(height: responsive.dp(2)),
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
                      items: _zonesData.cast<CityModel>(),
                      itemLabel: (zona) => zona.cityName,
                      onChanged: (zona) {
                        setState(() {
                          selectedZone = zona;
                        });
                      },
                    ),
                    SizedBox(height: responsive.dp(2)),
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
                      items: _areasData,
                      itemLabel: (area) => area.areaName,
                      onChanged: (area) {
                        setState(() {
                          selectedArea = area;
                        });
                      },
                    ),
                    SizedBox(height: responsive.dp(3)),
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
                                  leading: SvgPicture.asset(
                                      'assets/icons/business_days.svg',
                                      colorFilter: ColorFilter.mode(
                                          colors.primary, BlendMode.srcIn),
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
                                            runSpacing: 5.0,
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
                                                  selected: _selectedDays
                                                      .contains(day),
                                                  onSelected: (bool selected) {
                                                    setState(() {
                                                      if (selected) {
                                                        _selectedDays.add(day);
                                                      } else {
                                                        _selectedDays
                                                            .remove(day);
                                                      }
                                                    });
                                                  },
                                                  selectedColor: Colors.blue,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            30.0),
                                                  ),
                                                  showCheckmark: false,
                                                  labelPadding: const EdgeInsets
                                                      .symmetric(
                                                    vertical: 1.0,
                                                    horizontal: 4.0,
                                                  ),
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
                    SizedBox(height: responsive.dp(3)),
                    Center(
                      child: IconButton(
                        onPressed: _submitForm,
                        icon: Image.asset(
                          "assets/images/Solid_check_55.png",
                          width: 80,
                          height: 80,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    String? hintText,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return CustomTextField(
      showAsterisk: true,
      label: label,
      keyboardType: keyboardType,
      hintText: hintText ?? "",
      labelColor: const Color.fromARGB(255, 57, 56, 56),
      obscureText: false,
      controller: controller,
      validator: validator,
    );
  }

  Widget _buildDateField({
    required TextEditingController controller,
    required String label,
    required Function(DateTime) onDateSelected,
  }) {
    return CustomTextFieldSvgIcon(
      iconColor: const Color(0xFF003087),
      showAsterisk: true,
      label: label,
      keyboardType: TextInputType.none,
      hintText: "10/10/2023",
      labelColor: const Color.fromARGB(255, 57, 56, 56),
      obscureText: false,
      iconData: 'assets/icons/Calendar.svg',
      action: () {
        showDatePicker(
          context: context,
          initialDate: DateTime.now(),
          firstDate: DateTime(1900),
          lastDate: DateTime.now(),
        ).then((selectedDate) {
          if (selectedDate != null) {
            onDateSelected(selectedDate);
          }
        });
      },
      controller: controller,
    );
  }
}
