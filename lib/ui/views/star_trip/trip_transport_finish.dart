import 'package:appimotion_plus/controllers/employees/user_controller.dart';
import 'package:appimotion_plus/models/manegement/get_user_model.dart';
import 'package:appimotion_plus/models/trips/trip_indicators_result.dart';
import 'package:appimotion_plus/ui/views/star_trip/navigation_bar_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_svg/flutter_svg.dart' show SvgPicture;
import 'package:appimotion_plus/config/l10n/app_localizations.dart';

/// Clase `TripTransportFinish`.
///
/// Este widget muestra los detalles finales de un viaje completado, incluyendo indicadores de rendimiento, emisiones generadas y puntos obtenidos.
///
/// ### Características:
/// - Muestra un resumen del viaje con indicadores como duración, distancia, combustible y emisiones.
/// - Presenta un ícono representativo del tipo de vehículo utilizado.
/// - Permite regresar a la pantalla principal de la aplicación.
///

class TripTransportFinish extends ConsumerStatefulWidget {
  final TripIndicators tripIndicators;
  final String vehicle;
  const TripTransportFinish(
      {super.key, required this.tripIndicators, required this.vehicle});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _TripTransportFinishState();
}

class _TripTransportFinishState extends ConsumerState<TripTransportFinish> {
  GetUserModel? getUser;
  String? iconTypeVehicle;
  late final RegisterUserController _registerEntraId;

  Future<void> _getIconTypeVehicle() async {
    if (widget.vehicle.contains("Vehículo") || widget.vehicle.contains("Car")) {
      iconTypeVehicle = 'assets/icons/vehicle.svg';
    } else if (widget.vehicle.contains("Empresarial") ||
        widget.vehicle.contains("empresarial") ||
        widget.vehicle.contains("Business route")) {
      iconTypeVehicle = 'assets/icons/bussinesRoute.svg';
    } else if (widget.vehicle.contains("Caminata") ||
        widget.vehicle.contains("Walking")) {
      iconTypeVehicle = 'assets/icons/walk.svg';
    } else if (widget.vehicle.contains("Teletrabajo") ||
        widget.vehicle.contains("Remote work")) {
      iconTypeVehicle = 'assets/icons/Telecommuting.svg';
    } else if (widget.vehicle.contains("Bicicleta") ||
        widget.vehicle.contains("Bike")) {
      iconTypeVehicle = 'assets/icons/bicycle.svg';
    } else if (widget.vehicle.contains("Motocicleta") ||
        widget.vehicle.contains("Motorcycle")) {
      iconTypeVehicle = 'assets/icons/motorbyke.svg';
    } else if (widget.vehicle.contains("Buses") ||
        widget.vehicle.contains("Sistema metro") ||
        widget.vehicle.contains("Public transport")) {
      iconTypeVehicle = 'assets/icons/publicTransport.svg';
    } else {
      iconTypeVehicle = 'assets/icons/vehicle.svg';
    }
  }

  @override
  void initState() {
    super.initState();
    _registerEntraId = ref.read(registerUserControllerProvider);
    _initializeToken();
    _getIconTypeVehicle();
  }

  Future<void> _initializeToken() async {
    getUser = await _registerEntraId.getUserInfoController();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          // Lógica antes de salir
        }
      },
      child: Scaffold(
          body: SingleChildScrollView(
        child: Column(children: [
          Container(
              height: 270,
              decoration: const BoxDecoration(
                color: Color(0xFF003087),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(35.0),
                  bottomRight: Radius.circular(35.0),
                ),
              ),
              child: Center(
                  child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                    const SizedBox(height: 30),
                    Text(
                      AppLocalizations.of(context)!.endTripCongrats,
                      style: GoogleFonts.nunito(
                        fontSize: 24.0,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFFB8DF5B),
                      ),
                    ),
                    Text(
                      "+${widget.tripIndicators.indicatorsResult.points}",
                      style: GoogleFonts.nunito(
                        textStyle: Theme.of(context).textTheme.headlineMedium,
                        fontSize: 65,
                        color: Colors.white,
                        fontStyle: FontStyle.normal,
                      ),
                    ),
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: AppLocalizations.of(context)!.points,
                            style: GoogleFonts.nunito(
                              fontSize: 24.0,
                              fontWeight: FontWeight.w400,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ]))),
          const SizedBox(height: 16),
          Text(
            AppLocalizations.of(context)!.tripDetails,
            style: GoogleFonts.nunito(
                fontSize: 21,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF003087)),
          ),
          const SizedBox(height: 10),
          Container(
            width: 50,
            height: 50,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.blue,
            ),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: SvgPicture.asset(
                iconTypeVehicle!,
                colorFilter:
                    const ColorFilter.mode(Colors.white, BlendMode.srcIn),
              ),
            ),
          ),
          Text(widget.vehicle,
              style: GoogleFonts.nunito(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.blue)),
          Visibility(
            visible: widget.tripIndicators.message != "",
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Text(widget.tripIndicators.message,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.nunito(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.black)),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment
                .spaceEvenly, // Ajusta el espaciado entre los contenedores
            children: [
              SizedBox(
                width: 100,
                height: 100,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      'assets/icons/Time_L.svg',
                      height: 30,
                    ),
                    Text(
                        '${AppLocalizations.of(context)!.duration} \n ${widget.tripIndicators.indicatorsResult.tripDuration} Min'),
                  ],
                ),
              ),
              SizedBox(
                width: 100,
                height: 100,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      'assets/icons/Line_M.svg',
                      height: 30,
                      colorFilter:
                          const ColorFilter.mode(Colors.blue, BlendMode.srcIn),
                    ),
                    Text(
                        '${AppLocalizations.of(context)!.distance} \n  ${widget.tripIndicators.indicatorsResult.kilometres.toString()} Km'),
                  ],
                ),
              ),
              SizedBox(
                width: 100,
                height: 100,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      'assets/icons/Line_L.svg',
                      height: 30,
                    ),
                    Text(
                        '${AppLocalizations.of(context)!.fuel} \n ${widget.tripIndicators.indicatorsResult.fuel.toString()} L'),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                'assets/icons/Line.svg', // Ruta del archivo SVG
                colorFilter: const ColorFilter.mode(
                    Color.fromARGB(255, 254, 80, 0), BlendMode.srcIn),
                height: 15, // Color del icono
              ),
              const SizedBox(width: 5), // Espacio entre el icono y el texto
              Text(
                AppLocalizations.of(context)!.emissionsGenerated,
                style: GoogleFonts.nunito(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: const Color.fromARGB(255, 254, 80, 0),
                ),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment
                .spaceEvenly, // Ajusta el espaciado entre los contenedores
            children: [
              SizedBox(
                width: 100,
                height: 100,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'NOx',
                      style: GoogleFonts.nunito(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Colors.black87,
                      ),
                    ),
                    Text(
                      '${widget.tripIndicators.indicatorsResult.nox} g',
                      style: GoogleFonts.nunito(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: 100,
                height: 100,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    RichText(
                      text: TextSpan(
                        style: GoogleFonts.nunito(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Colors.black87,
                        ),
                        children: const [
                          TextSpan(
                            text: 'PM',
                          ),
                          TextSpan(
                            text: '2.5',
                            style: TextStyle(
                                fontSize:
                                    12), // Tamaño de fuente más pequeño para el '2'
                          ),
                        ],
                      ),
                    ),
                    Text(
                      '${widget.tripIndicators.indicatorsResult.pm25.toString()} g',
                      style: GoogleFonts.nunito(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: 100,
                height: 100,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    RichText(
                      text: TextSpan(
                        style: GoogleFonts.nunito(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Colors.black87,
                        ),
                        children: const [
                          TextSpan(
                            text: 'CO',
                          ),
                          TextSpan(
                            text: '2',
                            style: TextStyle(
                                fontSize:
                                    12), // Tamaño de fuente más pequeño para el '2'
                          ),
                        ],
                      ),
                    ),
                    Text(
                      '  ${widget.tripIndicators.indicatorsResult.co2.toString()} g',
                      style: GoogleFonts.nunito(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, NavigationBarView.routeName,
                  arguments: getUser);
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
      )),
    );
  }
}
