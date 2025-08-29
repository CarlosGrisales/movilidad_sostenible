import 'dart:io';
import 'package:appimotion_plus/controllers/controllers.dart';
import 'package:appimotion_plus/controllers/manegement/module_controller.dart';
import 'package:appimotion_plus/controllers/routes/trip_controller.dart';
import 'package:appimotion_plus/models/maps/emissions_simulation_model.dart';
import 'package:appimotion_plus/models/trips/validate_user_in_trip.dart';
import 'package:appimotion_plus/ui/views/shared_vehicle/trip_carpooling_list.dart';
import 'package:appimotion_plus/ui/views/star_trip/ongoing_trip_view.dart';
import 'package:appimotion_plus/ui/widgets/custom_show_dialog.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/ui/widgets/custom_textfiel_info.dart';
import 'package:appimotion_plus/ui/widgets/full_screen_loader.dart';
import 'package:appimotion_plus/utils/helpers/hours_centralizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'dart:core';
import 'package:flutter_svg/flutter_svg.dart' show SvgPicture;
import 'package:appimotion_plus/ui/providers/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

/// Clase `TripTransportDetails`.
///
/// Este widget muestra los detalles de un viaje seleccionado, incluyendo información sobre la ruta, simulación de emisiones, y opciones para iniciar el viaje o invitar pasajeros.
///
/// ### Características:
/// - Muestra información detallada de la ruta y el vehículo.
/// - Permite iniciar un viaje o invitar pasajeros si el viaje es compartido.
/// - Incluye un mapa interactivo con la ruta y los marcadores de origen y destino.
///

class TripTransportDetails extends ConsumerStatefulWidget {
  /// Variables requeridas para mostrar los detalles del viaje.
  final Future<List<CategoryClaimsModel>> futureCategoryClaims;
  final Future<List<VehicleSuggestedModel>> futureCategorySuggested;
  final TextEditingController direccionOrigen;
  final TextEditingController direccionDestino;
  final double latitudOrigen;
  final double latitudDestino;
  final double longitudOrigen;
  final double longitudDestino;

  /// Información adicional del viaje.
  final Routes routeInfo;
  final EmissionsSimulation emissionsSimulation;
  final String? vehicleData;
  final String? vehicleId;
  final double? transportPoints;
  final bool isShared;
  final String urlIconData;

  /// Constructor de la clase
  const TripTransportDetails({
    super.key,
    required this.futureCategoryClaims,
    required this.futureCategorySuggested,
    required this.direccionOrigen,
    required this.direccionDestino,
    required this.latitudOrigen,
    required this.latitudDestino,
    required this.longitudOrigen,
    required this.longitudDestino,
    required this.routeInfo,
    required this.emissionsSimulation,
    required this.vehicleData,
    required this.vehicleId,
    required this.transportPoints,
    required this.isShared,
    required this.urlIconData,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _TripTransport();
}

class _TripTransport extends ConsumerState<TripTransportDetails> {
  /// Altura inicial del contenedor inferior.
  double _bottomSheetHeight = 300.0;

  /// Estado de carga.
  bool isLoading = false;
  Routes? routeInfo;
  EmissionsSimulation? emissionsSimulation;
  String? iconData;
  String? vehicleData;
  String? vehicleId;
  double? transportPoints;
  bool showFirstContainer = true;

  /// Controladores y datos necesarios.
  late RegularTripController _tripsController;
  late ModuleController _module;
  List<ModuleData>? _moduleInfo;
  bool rutaEmpresarial = true;
  bool carroCompartido = true;
  bool isUserInZone = false;
  late Position position;
  String rutaEmpresarialName = "";
  String carroCompartidoName = "";
  bool isVisible = true;

  @override
  void initState() {
    super.initState();
    _tripsController = ref.read(regularTripControllerProvider);
    _module = ref.read(moduleControllerProvider);
    _loadModuleInfo();
  }

  /// Carga la información de los módulos disponibles.
  Future<void> _loadModuleInfo() async {
    isUserInZone = await UserDataPrefs().getIsUserInZone();
    final module = await _module.getModuleController();

    setState(() {
      _moduleInfo = module?.data;
      rutaEmpresarial = _moduleInfo?.any((moduleData) =>
              moduleData.moduleCode == 2 && moduleData.isActive) ??
          false;
      rutaEmpresarialName = _moduleInfo!
          .where((element) => element.moduleCode.toString().contains("2"))
          .first
          .moduleName;
      carroCompartidoName = _moduleInfo!
          .where((element) => element.moduleCode.toString().contains("3"))
          .first
          .moduleName;
      carroCompartido = _moduleInfo?.any((moduleData) =>
              moduleData.moduleCode == 3 && moduleData.isActive) ??
          false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              children: [
                Container(
                  color: Colors.white,
                  padding: const EdgeInsets.fromLTRB(15, 30, 15, 10),
                  child: Column(
                    children: [
                      CustomTextfielInfo(
                          iconData: 'assets/images/Solid.png',
                          title: widget.direccionOrigen.text,
                          subtitle:
                              AppLocalizations.of(context)!.startingPoint),
                      const SizedBox(height: 10),
                      CustomTextfielInfo(
                          iconData: 'assets/images/Solid.png',
                          title: widget.direccionDestino.text,
                          subtitle: AppLocalizations.of(context)!.destination),
                    ],
                  ),
                ),

                // MAPA
                Expanded(
                  child: GoogleMap(
                    myLocationButtonEnabled: false,
                    myLocationEnabled: true,
                    mapToolbarEnabled: false,
                    zoomControlsEnabled: false,
                    initialCameraPosition: ref
                        .watch(locationProvider.notifier)
                        .state
                        .initialCameraPosition,
                    markers:
                        ref.watch(navigationProvider).markers.values.toSet(),
                    polylines:
                        ref.watch(navigationProvider).polyline.values.toSet(),
                    onMapCreated: (GoogleMapController controller) async {
                      position = await ref
                          .watch(locationProvider.notifier)
                          .state
                          .getMyCurrentLocation();
                      await ref
                          .watch(locationProvider.notifier)
                          .state
                          .moveMapCamera(
                              LatLng(position.latitude, position.longitude),
                              controller);
                    },
                  ),
                ),

                // DETALLES FIJOS AL FINAL
                _tripDetialsSelect(
                  widget.routeInfo,
                  widget.emissionsSimulation,
                  widget.urlIconData,
                  widget.isShared,
                  widget.vehicleData,
                  widget.vehicleId,
                  widget.transportPoints,
                ),
              ],
            ),
          ),
          if (isLoading)
            Container(
              color: Colors.black54,
              child: const Center(
                child: FullScreenLoader(),
              ),
            ),
        ],
      ),
    );
  }

  Widget _tripDetialsSelect(
    Routes? routeInfo,
    EmissionsSimulation emissionsSimulation,
    iconDataVehicle,
    isShared,
    vehicleData,
    vehicleId,
    points,
  ) {
    final double minHeightPlatform = Platform.isIOS ? 400 : 350;
    final double maxHeightPlatform = Platform.isIOS ? 600 : 550;

    if (routeInfo == null) {
      return const SizedBox();
    }

    return GestureDetector(
      onVerticalDragUpdate: (details) {
        setState(() {
          _bottomSheetHeight -= details.primaryDelta!;
          _bottomSheetHeight =
              _bottomSheetHeight.clamp(minHeightPlatform, maxHeightPlatform);
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        height: isVisible
            ? _bottomSheetHeight
            : 80, // altura mínima cuando está contraído
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: SingleChildScrollView(
          physics: isVisible
              ? const BouncingScrollPhysics()
              : const NeverScrollableScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                // Botón desplegar / contraer
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Visibility(
                      visible: isVisible,
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back),
                        onPressed: () {
                          if (mounted) {
                            setState(() {
                              ref
                                  .read(navigationProvider.notifier)
                                  .removeRoute();
                            });
                            Navigator.pop(context);
                          }
                        },
                      ),
                    ),
                    Expanded(
                      child: TextButton.icon(
                        onPressed: () {
                          setState(() {
                            isVisible = !isVisible;
                          });
                        },
                        icon: Icon(isVisible
                            ? Icons.keyboard_arrow_down_sharp
                            : Icons.keyboard_arrow_up_sharp),
                        label: Text(
                          isVisible
                              ? AppLocalizations.of(context)!
                                  .trip_transport_menu_show_map_text
                              : AppLocalizations.of(context)!
                                  .trip_transport_menu_show_trip_information_text,
                        ),
                      ),
                    ),
                    Visibility(
                      visible: isVisible,
                      child: const SizedBox(
                          width:
                              48), // Placeholder para balancear el back button
                    ),
                  ],
                ),

                // Contenido visible al expandir
                Visibility(
                  visible: isVisible,
                  child: Column(
                    children: [
                      showFirstContainer
                          ? firstContainer(routeInfo, emissionsSimulation,
                              iconDataVehicle, vehicleData, points)
                          : secondContainer(routeInfo, emissionsSimulation,
                              iconDataVehicle, vehicleData, points),
                      const SizedBox(height: 10),

                      // Botón de invitar pasajeros
                      if (isShared && carroCompartido && isUserInZone)
                        Row(
                          children: [
                            Expanded(
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 20),
                                child: OutlinedButton(
                                  onPressed: () {
                                    CustomDialog(
                                      context,
                                      showTwoButtons: true,
                                      title: AppLocalizations.of(context)!
                                          .whenstartingyourtrip,
                                      content: '',
                                      onFirstButtonPressed: () {
                                        Navigator.pop(context);
                                      },
                                      onSecondButtonPressed: () {
                                        Navigator.pushReplacement(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                TripcarpoolingList(
                                              routeInfo: routeInfo,
                                              tripDuration: routeInfo
                                                  .data.durationMinutes,
                                              points: widget.transportPoints
                                                  .toString(),
                                              vehicleTypeId: vehicleId,
                                              direccionOrigen:
                                                  widget.direccionOrigen.text,
                                              latitudOrigen:
                                                  widget.latitudOrigen,
                                              longitudOrigen:
                                                  widget.longitudOrigen,
                                              direccionDestino:
                                                  widget.direccionDestino.text,
                                              latitudDestino:
                                                  widget.latitudDestino,
                                              longitudDestino:
                                                  widget.longitudDestino,
                                            ),
                                          ),
                                        );
                                      },
                                      sizeFound: 2.3,
                                    );
                                  },
                                  child: CustomText(
                                    text: AppLocalizations.of(context)!
                                        .toinvitepassengers,
                                    fontSize: 2.0,
                                    textColor: const Color(0xFF003087),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                      const SizedBox(height: 10),

                      // Botón de iniciar viaje
                      Row(
                        children: [
                          Expanded(
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 20),
                              child: FilledButton(
                                onPressed: () async {
                                  setState(() => isLoading = true);
                                  try {
                                    String timeZone = await FlutterTimezone
                                        .getLocalTimezone();

                                    var response = await _tripsController
                                        .startTripController(
                                      timeZone: timeZone,
                                      tripDuration: routeInfo
                                          .data.durationMinutes
                                          .toDouble(),
                                      dateTimeEnd:
                                          HoursCentralization.adjustDateFromNow(
                                              routeInfo.data.durationMinutes),
                                      vehicleTypeId: vehicleId,
                                      tripType: 3,
                                      direccionOrigen:
                                          widget.direccionOrigen.text,
                                      latitudOrigen: widget.latitudOrigen,
                                      longitudOrigen: widget.longitudOrigen,
                                      direccionDestino:
                                          widget.direccionDestino.text,
                                      latitudDestino: widget.latitudDestino,
                                      longitudDestino: widget.longitudDestino,
                                    );

                                    if (response == "SessionExpired") return;

                                    if (response != "Error" &&
                                        response != null) {
                                      await Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) {
                                            ref
                                                .watch(
                                                    navigationProvider.notifier)
                                                .setDestination(
                                                  TripLocationLatLong(
                                                    adress: widget
                                                        .direccionDestino.text,
                                                    latitude:
                                                        widget.latitudDestino,
                                                    longitude:
                                                        widget.longitudDestino,
                                                  ),
                                                  vehicleData.toString(),
                                                );
                                            return OngoingTripView(
                                              vehicleTypeId:
                                                  vehicleData.toString(),
                                              vehiclePoints: points,
                                            );
                                          },
                                        ),
                                      );
                                    } else {
                                      _showErrorDialog(
                                          "¡Ups!",
                                          AppLocalizations.of(context)!
                                              .somethingWentWrong);
                                    }
                                  } catch (e) {
                                    _showErrorDialog(
                                        "¡Ups!",
                                        AppLocalizations.of(context)!
                                            .somethingWentWrong);
                                  } finally {
                                    setState(() => isLoading = false);
                                  }
                                },
                                style: const ButtonStyle(
                                  backgroundColor:
                                      WidgetStatePropertyAll<Color>(
                                    Color(0xFF003087),
                                  ),
                                ),
                                child: CustomText(
                                  text: AppLocalizations.of(context)!.start,
                                  fontSize: 2.0,
                                  textColor: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

//diseño primer parte de contenedor de detalles de viaje
  Widget firstContainer(
      Routes? routeInfo,
      EmissionsSimulation? emissionsSimulation,
      iconDataVehicle,
      vehicleData,
      points) {
    int durationMinutes = routeInfo!.data.durationMinutes;
    String startTime =
        HoursCentralization.transformHourToLocalTime(routeInfo.data.startTime);
    String endTime =
        HoursCentralization.transformHourToLocalTime(routeInfo.data.endTime);
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30.0),
        color: Colors.white,
        boxShadow: const [
          BoxShadow(
            color: Colors.grey, // Color de la sombra
            spreadRadius: 2, // Radio de expansión de la sombra
            blurRadius: 7, // Radio de desenfoque de la sombra
            offset: Offset(0, 5), // Desplazamiento de la sombra
          ),
        ],
        border: Border.all(
          color: Colors.blue, // Color del borde
          width: 2.0, // Grosor del borde
        ),
      ),
      padding: const EdgeInsets.all(16.0),
      margin: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                height: 35,
                width: 35,
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.blue, // Color del círculo
                ),
                child: SvgPicture.asset(
                  'assets/icons/$iconDataVehicle',
                  fit: BoxFit.contain,
                  colorFilter:
                      const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 180,
                    child: CustomText(
                      text: vehicleData.toString(),
                      fontSize: 2.2,
                      textColor: Colors.blue,
                      isBold: true,
                    ),
                  ),
                  CustomText(
                    text:
                        '$durationMinutes ${AppLocalizations.of(context)!.minutes}',
                    fontSize: 1.6,
                    textColor: Colors.black,
                  ),
                ],
              ),
              Column(
                children: [
                  Row(
                    children: [
                      const CustomText(
                        text: '+',
                        fontSize: 2.1,
                        isBold: true,
                        textColor: Colors.black,
                      ),
                      CustomText(
                          text: points.toString(),
                          fontSize: 2.1,
                          isBold: true,
                          textColor: Colors.black)
                    ],
                  ),
                  CustomText(
                      text: AppLocalizations.of(context)!.points,
                      fontSize: 1.2,
                      textColor: Colors.black)
                ],
              ),
            ],
          ),
          const SizedBox(height: 10.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: AppLocalizations.of(context)!.startInYourLocation,
                    fontSize: 1.6,
                    textColor: Colors.black,
                    isBold: true,
                  ),
                  // Verifica la longitud de la cadena y agrega un salto de línea si es necesario
                  widget.direccionOrigen.text.length > 16
                      ? CustomText(
                          // Divide la cadena en varias líneas, cada una de máximo 14 caracteres
                          text: _splitString(widget.direccionOrigen.text),
                          fontSize: 1.6,
                          textColor: Colors.black,
                        )
                      : CustomText(
                          text: widget.direccionOrigen.text,
                          fontSize: 1.6,
                          textColor: Colors.black,
                        ),
                ],
              ),
              const SizedBox(),
              CustomText(
                text: startTime,
                fontSize: 1.6,
                isBold: true,
                textColor: Colors.black,
              )
            ],
          ),
          const SizedBox(height: 10.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: AppLocalizations.of(context)!.endInLocation,
                    fontSize: 1.6,
                    textColor: Colors.black,
                    isBold: true,
                  ),
                  // Verifica la longitud de la cadena y agrega un salto de línea si es necesario
                  widget.direccionDestino.text.length > 14
                      ? CustomText(
                          // Divide la cadena en varias líneas, cada una de máximo 14 caracteres
                          text: _splitString(widget.direccionDestino.text),
                          fontSize: 1.6,
                          textColor: Colors.black,
                        )
                      : CustomText(
                          text: widget.direccionDestino.text,
                          fontSize: 1.6,
                          textColor: Colors.black,
                        ),
                ],
              ),
              const SizedBox(),
              CustomText(
                text: endTime,
                fontSize: 1.6,
                isBold: true,
                textColor: Colors.black,
              )
            ],
          ),
          const SizedBox(height: 10.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(),
              TextButton.icon(
                onPressed: () {
                  setState(() {
                    showFirstContainer = !showFirstContainer;
                  });
                },
                icon: const Icon(Icons.arrow_drop_down_sharp,
                    color: Color(0xFFFE5000)),
                label: CustomText(
                    text: AppLocalizations.of(context)!.indicatorsofmyjourney,
                    fontSize: 1.6,
                    textColor: const Color(0xFFFE5000)),
              ),
              const SizedBox(),
            ],
          ),
        ],
      ),
    );
  }

  String _splitString(String text) {
    List<String> lines = [];
    while (text.length > 16) {
      lines.add(text.substring(0, 16));
      text = text.substring(16);
    }
    lines.add(text);
    return lines.join('\n');
  }

//diseño segunda parte de contenedor de detalles de viaje
  Widget secondContainer(
      Routes? routeInfo,
      EmissionsSimulation emissionsSimulation,
      iconDataVehicle,
      vehicleData,
      points) {
    String fuel = emissionsSimulation.data.fuel.toString();
    String durationMinutesStr = routeInfo!.data.durationMinutesStr;
    String distanceKilometersStr = routeInfo.data.distanceKilometersStr;
    //String points = emissionsSimulation.data.points.toString();
    String noxStr = emissionsSimulation.data.nox.toString();
    String pM25Str = emissionsSimulation.data.pm25.toString();
    String c02Str = emissionsSimulation.data.co2.toString();

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30.0),
        color: Colors.white,
        boxShadow: const [
          BoxShadow(
            color: Colors.grey, // Color de la sombra
            spreadRadius: 2, // Radio de expansión de la sombra
            blurRadius: 7, // Radio de desenfoque de la sombra
            offset: Offset(0, 5), // Desplazamiento de la sombra
          ),
        ],
        border: Border.all(
          color: Colors.blue, // Color del borde
          width: 2.0, // Grosor del borde
        ),
      ),
      padding: const EdgeInsets.all(16.0),
      margin: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                height: 35,
                width: 35,
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.blue, // Color del círculo
                ),
                child: SvgPicture.asset(
                  'assets/icons/$iconDataVehicle',
                  fit: BoxFit.contain,
                  colorFilter:
                      const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 180,
                    child: CustomText(
                      text: vehicleData.toString(),
                      fontSize: 2.2,
                      textColor: Colors.blue,
                      isBold: true,
                    ),
                  ),
                  CustomText(
                    text: durationMinutesStr,
                    fontSize: 1.6,
                    textColor: Colors.black,
                  ),
                ],
              ),
              const SizedBox(),
              Column(
                children: [
                  Row(
                    children: [
                      const CustomText(
                        text: '+',
                        fontSize: 2.2,
                        isBold: true,
                        textColor: Colors.black,
                      ),
                      CustomText(
                          text: points.toString(),
                          fontSize: 2.2,
                          isBold: true,
                          textColor: Colors.black)
                    ],
                  ),
                  CustomText(
                      text: AppLocalizations.of(context)!.points,
                      fontSize: 1.2,
                      textColor: Colors.black)
                ],
              ),
            ],
          ),
          const SizedBox(height: 2.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(),
              TextButton.icon(
                onPressed: () {
                  setState(() {
                    showFirstContainer = !showFirstContainer;
                  });
                },
                icon: const Icon(Icons.arrow_drop_down_sharp,
                    color: Color(0xFFFE5000)),
                label: CustomText(
                    text: AppLocalizations.of(context)!.indicatorsofmyjourney,
                    fontSize: 1.6,
                    textColor: const Color(0xFFFE5000)),
              ),
              const SizedBox(),
            ],
          ),
          const SizedBox(height: 2.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Column(
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on,
                        color: Colors.blue,
                        size: 12,
                      ),
                      CustomText(
                          text: AppLocalizations.of(context)!.distance,
                          fontSize: 1.6,
                          isBold: true,
                          textColor: Colors.black)
                    ],
                  ),
                  CustomText(
                      text: distanceKilometersStr,
                      fontSize: 1.2,
                      textColor: Colors.black)
                ],
              ),
              Column(
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on,
                        color: Colors.blue,
                        size: 12,
                      ),
                      CustomText(
                          text: AppLocalizations.of(context)!.fuel,
                          fontSize: 1.6,
                          isBold: true,
                          textColor: Colors.black)
                    ],
                  ),
                  CustomText(
                      text: '$fuel L', fontSize: 1.2, textColor: Colors.black)
                ],
              ),
            ],
          ),
          const SizedBox(height: 10.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(),
              const Icon(
                Icons.cloud_done,
                color: Color(0xFFFE5000),
                size: 16,
              ),
              CustomText(
                  text: AppLocalizations.of(context)!.emissionsGenerated,
                  fontSize: 1.6,
                  textColor: const Color(0xFFFE5000)),
              const SizedBox(),
            ],
          ),
          const SizedBox(height: 5.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Column(
                children: [
                  const Row(
                    children: [
                      CustomText(
                          text: 'NOx',
                          fontSize: 1.6,
                          isBold: true,
                          textColor: Colors.black)
                    ],
                  ),
                  CustomText(
                      text: noxStr, fontSize: 1.2, textColor: Colors.black)
                ],
              ),
              Column(
                children: [
                  const Row(
                    children: [
                      CustomText(
                          text: 'PM2.5',
                          fontSize: 1.6,
                          isBold: true,
                          textColor: Colors.black)
                    ],
                  ),
                  CustomText(
                      text: pM25Str, fontSize: 1.2, textColor: Colors.black)
                ],
              ),
              Column(
                children: [
                  const Row(
                    children: [
                      CustomText(
                          text: 'CO2',
                          fontSize: 1.6,
                          isBold: true,
                          textColor: Colors.black)
                    ],
                  ),
                  CustomText(
                      text: c02Str, fontSize: 1.2, textColor: Colors.black)
                ],
              ),
            ],
          ),
          const SizedBox(height: 10.0),
        ],
      ),
    );
  }

  void _showErrorDialog(String title, String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(AppLocalizations.of(context)!.ok),
            ),
          ],
        );
      },
    );
  }
}
