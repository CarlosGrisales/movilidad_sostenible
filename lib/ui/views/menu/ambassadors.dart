import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/controllers/employees/userscore_controller.dart';
import 'package:appimotion_plus/controllers/preferences/user_data_prefs.dart';
import 'package:appimotion_plus/models/employees/topincurrentcampaign.dart';
import 'package:appimotion_plus/ui/views/menu/widgets/custom_circular_image.dart';
import 'package:appimotion_plus/ui/widgets/custom_modifiable.dart';
import 'package:appimotion_plus/ui/views/menu/widgets/custom_sized_text_box.dart';
import 'package:flutter/material.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Clase `Ambassadors`.
///
/// Este widget representa la vista de embajadores, mostrando un ranking de los usuarios destacados en la campaña actual.
/// Incluye una lista de los mejores participantes con sus posiciones, nombres y puntos acumulados.
///
/// ### Características:
/// - Muestra los tres primeros lugares de forma destacada con imágenes y posiciones.
/// - Lista adicional para los participantes restantes.
/// - Diseño dinámico y responsivo.
/// - Recupera datos de la campaña actual desde un controlador.
///
/// ### Métodos principales:
/// - **`getCampaign`**: Recupera la lista de usuarios destacados en la campaña actual.
/// - **`getNumberWidgets`**: Genera widgets dinámicos para mostrar las posiciones de los usuarios destacados.
///
/// ### Parámetros:
/// - Este widget no recibe parámetros adicionales, pero utiliza un controlador para obtener los datos de los usuarios.
class Ambassadors extends ConsumerStatefulWidget {
  /// Constructor de la clase `Ambassadors`.
  const Ambassadors({
    Key? key,
  }) : super(key: key);

  @override
  ConsumerState<Ambassadors> createState() => _AmbassadorsState();
}

class _AmbassadorsState extends ConsumerState<Ambassadors> {
  /// Controlador para manejar los datos de puntuación de los usuarios.
  late final UserScoreController _userScoreController;

  /// Preferencias de datos del usuario.
  final userDataPrefs = UserDataPrefs();

  /// Lista de usuarios destacados en la campaña actual.
  List<Topincurrentcampaign> _listtopincurren = [];

  @override
  void initState() {
    super.initState();
    _userScoreController = ref.read(userScoreControllerProvider);
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await getCampaign();
    });
  }

  Future<void> getCampaign() async {
    List<Topincurrentcampaign> users =
        await _userScoreController.gettopincurrentcampaign();
    setState(() {
      _listtopincurren = users;
    });
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> getNumberWidgets(List<Topincurrentcampaign> list) {
      List<Widget> widgets = [];

      if (list.isEmpty) {
        return widgets;
      }
      if (list.length == 1) {
        widgets.add(Positioned(
          top: MediaQuery.of(context).size.height * 0.330,
          left: MediaQuery.of(context).size.width * 0.47,
          child: Image.asset('assets/images/number_one.png'),
        ));
        widgets.add(Positioned(
          top: MediaQuery.of(context).size.height * 0.14,
          left: MediaQuery.of(context).size.width * 0.39,
          child: const CircularImageWithCircularBorder(
            imagePath: 'assets/images/foto.png',
            imageSize: 80.0,
            borderWidth: 2.0,
            borderColor: Colors.blue,
          ),
        ));
        widgets.add(Positioned(
          top: MediaQuery.of(context).size.height * 0.13,
          left: MediaQuery.of(context).size.width * 0.38,
          child: SvgPicture.asset(
            'assets/icons/Group_143.svg',
            colorFilter: const ColorFilter.mode(Colors.blue, BlendMode.srcIn),
          ),
        ));
      }
      if (list.length == 2) {
        widgets.add(Positioned(
          top: MediaQuery.of(context).size.height * 0.330,
          left: MediaQuery.of(context).size.width * 0.15,
          child: Image.asset('assets/images/number_two.png'),
        ));
        widgets.add(Positioned(
          top: MediaQuery.of(context).size.height * 0.330,
          left: MediaQuery.of(context).size.width * 0.47,
          child: Image.asset('assets/images/number_one.png'),
        ));
        widgets.add(Positioned(
          top: MediaQuery.of(context).size.height * 0.14,
          left: MediaQuery.of(context).size.width * 0.074,
          child: const CircularImageWithCircularBorder(
            imagePath: 'assets/images/foto.png',
            imageSize: 80.0,
            borderWidth: 2.0,
            borderColor: Colors.blue,
          ),
        ));
        widgets.add(Positioned(
          top: MediaQuery.of(context).size.height * 0.14,
          left: MediaQuery.of(context).size.width * 0.39,
          child: const CircularImageWithCircularBorder(
            imagePath: 'assets/images/foto.png',
            imageSize: 80.0,
            borderWidth: 2.0,
            borderColor: Colors.blue,
          ),
        ));
        widgets.add(Positioned(
          top: MediaQuery.of(context).size.height * 0.14,
          left: MediaQuery.of(context).size.width * 0.06,
          child: SvgPicture.asset(
            'assets/icons/Group_143.svg',
            colorFilter: const ColorFilter.mode(Colors.blue, BlendMode.srcIn),
          ),
        ));
        widgets.add(Positioned(
          top: MediaQuery.of(context).size.height * 0.13,
          left: MediaQuery.of(context).size.width * 0.38,
          child: SvgPicture.asset(
            'assets/icons/Group_143.svg',
            colorFilter: const ColorFilter.mode(Colors.blue, BlendMode.srcIn),
          ),
        ));
      }
      if (list.length >= 3) {
        widgets.add(Positioned(
          top: MediaQuery.of(context).size.height * 0.330,
          left: MediaQuery.of(context).size.width * 0.15,
          child: Image.asset('assets/images/number_two.png'),
        ));
        widgets.add(Positioned(
          top: MediaQuery.of(context).size.height * 0.330,
          left: MediaQuery.of(context).size.width * 0.47,
          child: Image.asset('assets/images/number_one.png'),
        ));
        widgets.add(
          Positioned(
            top: MediaQuery.of(context).size.height * 0.330,
            left: MediaQuery.of(context).size.width * 0.8,
            child: Image.asset('assets/images/Number_Thre.png'),
          ),
        );
        widgets.add(Positioned(
          top: MediaQuery.of(context).size.height * 0.14,
          left: MediaQuery.of(context).size.width * 0.73,
          child: const CircularImageWithCircularBorder(
            imagePath: 'assets/images/foto.png',
            imageSize: 80.0,
            borderWidth: 2.0,
            borderColor: Colors.blue,
          ),
        ));
        widgets.add(Positioned(
          top: MediaQuery.of(context).size.height * 0.14,
          left: MediaQuery.of(context).size.width * 0.074,
          child: const CircularImageWithCircularBorder(
            imagePath: 'assets/images/foto.png',
            imageSize: 80.0,
            borderWidth: 2.0,
            borderColor: Colors.blue,
          ),
        ));
        widgets.add(Positioned(
          top: MediaQuery.of(context).size.height * 0.13,
          left: MediaQuery.of(context).size.width * 0.39,
          child: const CircularImageWithCircularBorder(
            imagePath: 'assets/images/foto.png',
            imageSize: 80.0,
            borderWidth: 2.0,
            borderColor: Colors.blue,
          ),
        ));
        widgets.add(Positioned(
          top: MediaQuery.of(context).size.height * 0.14,
          left: MediaQuery.of(context).size.width * 0.06,
          child: SvgPicture.asset(
            'assets/icons/Group_143.svg',
            colorFilter: const ColorFilter.mode(Colors.blue, BlendMode.srcIn),
          ),
        ));
        widgets.add(Positioned(
          top: MediaQuery.of(context).size.height * 0.13,
          left: MediaQuery.of(context).size.width * 0.38,
          child: SvgPicture.asset(
            'assets/icons/Group_143.svg',
            colorFilter: const ColorFilter.mode(Colors.blue, BlendMode.srcIn),
          ),
        ));
        widgets.add(Positioned(
          top: MediaQuery.of(context).size.height * 0.14,
          left: MediaQuery.of(context).size.width * 0.72,
          child: SvgPicture.asset(
            'assets/icons/Group_143.svg',
            colorFilter: const ColorFilter.mode(Colors.blue, BlendMode.srcIn),
          ),
        ));
      }

      return widgets;
    }

    final List<Widget> svgWidgets5 = List.generate(
      1,
      (index) => Positioned(
        left: 0,
        right: 0,
        bottom: MediaQuery.of(context).size.height * -0.05,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: const [
              BoxShadow(
                blurRadius: 22.0,
                color: Color(0x33000000),
                offset: Offset(0.0, 0.0),
                spreadRadius: 4.0,
              )
            ],
            borderRadius: BorderRadius.circular(50.0),
          ),
          height: MediaQuery.of(context).size.height * 0.65,
        ),
      ),
    );

    final List<Widget> allWidgets = [
      ...svgWidgets5,
    ];
    int counter = 0;
    return Scaffold(
      backgroundColor: Colors.white,
      body: _listtopincurren.isNotEmpty
          ? Stack(
              children: [
                // Fondo
                Positioned.fill(
                  child: Container(
                    color: Colors.white,
                  ),
                ),
                // Contenido
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.only(top: 50),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          onPressed: () async {
                            Navigator.of(context).pop(true);
                          },
                          icon: const Icon(
                            Icons.arrow_back,
                            color: Color(0xFF003087),
                          ),
                        ),
                        CustomText(
                          text: AppLocalizations.of(context)!.ambassadors,
                          fontSize: 2.5,
                          isBold: true,
                          textColor: const Color(0xFF003087),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(width: 48),
                      ],
                    ),
                  ),
                ),
                // ...
                ...allWidgets,
                Positioned(
                  top: MediaQuery.of(context).size.height * 0.2,
                  left: MediaQuery.of(context).size.width * 0.37,
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width * 0.25,
                    height: MediaQuery.of(context).size.height * 0.155,
                    child: _listtopincurren.isNotEmpty
                        ? SizedTextBox(
                            width: MediaQuery.of(context).size.width * 0.2,
                            height: MediaQuery.of(context).size.height * 0.25,
                            text: _listtopincurren[0].name ?? '',
                            text2: _listtopincurren[0]
                                    .accumulatedPoints
                                    ?.toStringAsFixed(2) ??
                                '',
                            textColor: Colors.black,
                            borderColor: Colors.blue,
                            borderWidth: 2.0,
                            borderRadius: 25.0,
                          )
                        : const SizedBox(),
                  ),
                ),

                Positioned(
                  top: MediaQuery.of(context).size.height * 0.225,
                  left: MediaQuery.of(context).size.width * 0.05,
                  child: _listtopincurren.length > 1
                      ? SizedBox(
                          width: MediaQuery.of(context).size.width * 0.25,
                          height: MediaQuery.of(context).size.height * 0.13,
                          child: SizedTextBox(
                            width: MediaQuery.of(context).size.width * 0.2,
                            height: MediaQuery.of(context).size.height * 0.15,
                            text: _listtopincurren[1].name ?? '',
                            text2: _listtopincurren[1]
                                    .accumulatedPoints
                                    ?.toStringAsFixed(2) ??
                                '',
                            textColor: Colors.black,
                            borderColor: Colors.blue,
                            borderWidth: 2.0,
                            borderRadius: 25.0,
                          ),
                        )
                      : const SizedBox(),
                ),

                Positioned(
                  top: MediaQuery.of(context).size.height * 0.22,
                  left: MediaQuery.of(context).size.width * 0.7,
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width * 0.25,
                    height: MediaQuery.of(context).size.height * 0.135,
                    child: _listtopincurren.length > 2
                        ? SizedTextBox(
                            width: MediaQuery.of(context).size.width * 0.2,
                            height: MediaQuery.of(context).size.height * 0.12,
                            text: _listtopincurren[2].name ?? '',
                            text2: _listtopincurren[2]
                                    .accumulatedPoints
                                    ?.toStringAsFixed(2) ??
                                '',
                            textColor: Colors.black,
                            borderColor: Colors.blue,
                            borderWidth: 2.0,
                            borderRadius: 25.0,
                          )
                        : const SizedBox(),
                  ),
                ),

                ...getNumberWidgets(_listtopincurren),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: SizedBox(
                    height: MediaQuery.of(context).size.height * 0.598,
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          if (_listtopincurren.length >= 4)
                            SizedBox(
                              height: MediaQuery.of(context).size.height * 1,
                              child: ListView.builder(
                                itemCount: _listtopincurren.length - 3,
                                itemBuilder: (context, index) {
                                  final topincurrentcampaign =
                                      _listtopincurren[index + 3];
                                  counter = index + 4;
                                  return Modifiable(
                                    svgPath1: 'assets/icons/foto.svg',
                                    text1: topincurrentcampaign.name ?? '',
                                    text2: '#$counter',
                                    text3: topincurrentcampaign
                                            .accumulatedPoints
                                            ?.toStringAsFixed(2) ??
                                        '',
                                    text4: AppLocalizations.of(context)!.points,
                                  );
                                },
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            )
          : Column(
              children: [
                Container(
                  padding: const EdgeInsets.only(top: 50),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        onPressed: () async {
                          Navigator.of(context).pop(true);
                        },
                        icon: const Icon(
                          Icons.arrow_back,
                          color: Color(0xFF003087),
                        ),
                      ),
                      CustomText(
                        text: AppLocalizations.of(context)!.ambassadors,
                        fontSize: 2.5,
                        isBold: true,
                        textColor: const Color(0xFF003087),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(width: 48),
                    ],
                  ),
                ),
                const Spacer(),
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: CustomText(
                      text: AppLocalizations.of(context)!.ambassadorssubtitle,
                      fontSize: 2.1,
                      textColor: const Color(0XFF0099FF),
                      textAlign: TextAlign.center,
                      maxLines: 4,
                    ),
                  ),
                ),
                const Spacer(),
              ],
            ),
    );
  }
}
