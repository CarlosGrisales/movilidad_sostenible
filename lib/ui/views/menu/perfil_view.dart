import 'package:appimotion_plus/controllers/employees/user_controller.dart';
import 'package:appimotion_plus/models/employees/user_profile_model.dart';
import 'package:appimotion_plus/ui/views/menu/edit_profile_first_view.dart';
import 'package:appimotion_plus/ui/views/menu/widgets/custom_content_formulario_perfil.dart';
import 'package:appimotion_plus/ui/widgets/custom_icon_button_img.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/ui/widgets/full_screen_loader.dart';
import 'package:appimotion_plus/utils/responsive.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:intl/intl.dart';

/// Clase `Profile`.
///
/// Este widget permite al usuario visualizar su información personal, como nombre, apellido, número de teléfono, prefijo telefónico, fecha de nacimiento y género.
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
class ProfileView extends ConsumerStatefulWidget {
  const ProfileView({Key? key}) : super(key: key);

  @override
  ConsumerState<ProfileView> createState() => _ProfileState();
}

class _ProfileState extends ConsumerState<ProfileView> {
  late final RegisterUserController userPerilController;
  UserProfile? perfilData;
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    userPerilController = ref.read(registerUserControllerProvider);
    _initializeData();
  }

  Future<void> _initializeData() async {
    try {
      final data = await userPerilController.getUserProfileMobile();
      if (mounted) {
        setState(() {
          perfilData = data;
          isLoading = false; // Datos cargados, desactiva el estado de carga
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          errorMessage = "Error al cargar el perfil: $e";
          isLoading =
              false; // Desactiva el estado de carga incluso si hay error
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final Responsive responsive = Responsive.fromContext(context);

    // Mostrar pantalla de carga mientras isLoading es true
    if (isLoading) {
      return const Scaffold(
        body: Center(
          child: FullScreenLoader(), // Indicador de carga
        ),
      );
    }

    // Mostrar mensaje de error si ocurrió un error
    if (errorMessage != null) {
      return Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: CustomText(
            text: errorMessage!,
            fontSize: 2.0,
            isBold: true,
            textColor: Colors.red,
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    // Construir la vista principal si los datos están disponibles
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
              text: AppLocalizations.of(context)!.profile,
              fontSize: 2.4,
              isBold: true,
              textColor: const Color(0xFF003087),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: responsive.dp(0.8)),
            CustomText(
              text: perfilData?.userName ?? "Sin dato",
              fontSize: 1.7,
              isBold: true,
              textColor: const Color(0xFF003087),
              textAlign: TextAlign.center,
            ),
            CustomText(
              text: perfilData?.clientHeadquarters.areas[0].areaName ??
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
            key: const Key('editProfileButton'),
            icon: const CustomIconButtonImg(
              size: 65,
              onPressed: null,
              svgPath: 'assets/icons/Line_edit_40.svg',
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => EditProfileView(perfilData: perfilData),
                ),
              );
            },
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: FullScreenLoader())
          : errorMessage != null
              ? Center(
                  child: CustomText(
                    text: errorMessage!,
                    fontSize: 2.0,
                    isBold: true,
                    textColor: Colors.red,
                    textAlign: TextAlign.center,
                  ),
                )
              : SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 16, right: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          child: CustomText(
                            text: AppLocalizations.of(context)!
                                .accountinformation, //ajustar
                            fontSize: 1.6,
                            textAlign: TextAlign.left,
                          ),
                        ),
                        ContentFormularioWidget(
                          title: AppLocalizations.of(context)!.givenNames,
                          subtitle: perfilData?.userName ?? "Sin dato",
                        ),
                        ContentFormularioWidget(
                          title: AppLocalizations.of(context)!.electronicmail,
                          subtitle: perfilData?.email ?? "Sin dato",
                        ),
                        ContentFormularioWidget(
                          title: AppLocalizations.of(context)!.dateBirth,
                          subtitle: perfilData?.birthDate != null
                              ? DateFormat('dd/MM/yyyy').format(
                                  DateFormat('dd/MM/yyyy HH:mm:ss')
                                      .parse(perfilData!.birthDate),
                                )
                              : "Sin dato",
                        ),
                        ContentFormularioWidget(
                          title: AppLocalizations.of(context)!.cellphone,
                          subtitle: perfilData?.telephoneNumber ?? "Sin dato",
                        ),
                        ContentFormularioWidget(
                          title: AppLocalizations.of(context)!.address,
                          subtitle: perfilData?.address ?? "Sin dato",
                        ),
                        ContentFormularioWidget(
                          title: AppLocalizations.of(context)!
                              .register_form_first_information_gender_text,
                          subtitle: perfilData?.genderUser.name ?? "Sin dato",
                        ),
                        ContentFormularioWidget(
                          title: AppLocalizations.of(context)!.usualTransport,
                          subtitle: perfilData
                                  ?.usualTransportation?.transportationName ??
                              "Sin dato",
                        ),
                        ContentFormularioWidget(
                          title: AppLocalizations.of(context)!
                              .register_form_work_information_work_days_text,
                          subtitle: perfilData?.daysWorkWeek != null
                              ? perfilData!.daysWorkWeek
                                  .map((day) => day[0])
                                  .join(", ")
                              : "Sin dato",
                        ),
                        ContentFormularioWidget(
                          title: AppLocalizations.of(context)!
                              .register_form_work_information_dependency_text,
                          subtitle: perfilData
                                  ?.clientHeadquarters.areas[0].areaName ??
                              "Sin dato",
                        ),
                        ContentFormularioWidget(
                          title: AppLocalizations.of(context)!
                              .register_form_work_information_headquarter_text,
                          subtitle:
                              perfilData?.clientHeadquarters.headquartersName ??
                                  "Sin dato",
                        ),
                      ],
                    ),
                  ),
                ),
    );
  }
}
