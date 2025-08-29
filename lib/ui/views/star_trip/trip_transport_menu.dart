import 'package:appimotion_plus/controllers/manegement/module_controller.dart';
import 'package:appimotion_plus/controllers/maps/routes_controller.dart';
import 'package:appimotion_plus/controllers/preferences/user_data_prefs.dart';
import 'package:appimotion_plus/models/manegement/category_model.dart';
import 'package:appimotion_plus/models/manegement/module_model.dart';
import 'package:appimotion_plus/models/maps/emissions_simulation_model.dart';
import 'package:appimotion_plus/models/trips/routes_model.dart';
import 'package:appimotion_plus/models/trips/validate_user_in_trip.dart';
import 'package:appimotion_plus/ui/views/business_route/trip_company_bus_list.dart';
import 'package:appimotion_plus/ui/views/shared_vehicle/trip_carpooling_drivers_list.dart';
import 'package:appimotion_plus/ui/views/star_trip/trip_transport_details.dart';
import 'package:appimotion_plus/ui/widgets/custom_button_transport.dart';
import 'package:appimotion_plus/ui/widgets/custom_button_transport_expandable.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/ui/widgets/custom_textfiel_info.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_dialogs.dart';
import 'package:appimotion_plus/ui/widgets/full_screen_loader.dart';
import 'package:appimotion_plus/utils/responsive.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'dart:core';
import 'package:appimotion_plus/ui/providers/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';

/// Clase `TripTransportMenu`.
///
/// Este widget permite al usuario seleccionar un medio de transporte para su viaje, mostrando un mapa interactivo y una lista de vehículos disponibles.
///
/// ### Características:
/// - Muestra un mapa interactivo con la ubicación actual del usuario.
/// - Permite seleccionar entre vehículos sugeridos y disponibles.
/// - Incluye opciones para rutas empresariales y carpooling.
/// - Maneja errores y muestra mensajes en caso de fallos.
///

class TripTransportMenu extends ConsumerStatefulWidget {
  final Future<List<CategoryClaimsModel>> futureCategoryClaims;
  final Future<List<VehicleSuggestedModel>> futureCategorySuggested;
  final TextEditingController direccionOrigen;
  final TextEditingController direccionDestino;
  final double latitudOrigen;
  final double latitudDestino;
  final double longitudOrigen;
  final double longitudDestino;
  const TripTransportMenu({
    super.key,
    required this.futureCategoryClaims,
    required this.futureCategorySuggested,
    required this.direccionOrigen,
    required this.direccionDestino,
    required this.latitudOrigen,
    required this.latitudDestino,
    required this.longitudOrigen,
    required this.longitudDestino,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _TripTransport();
}

class _TripTransport extends ConsumerState<TripTransportMenu> {
  String selectTransportId = '';
  LatLng destination = const LatLng(0, 0);
  bool isLoading = false;
  Routes? routeInfo;
  EmissionsSimulation? emissionsSimulation;
  String? iconData;
  String? vehicleData;
  String? vehicleId;
  double? transportPoints;
  late final ModuleController _module;
  late final InfoDetailRoutesController _infoDetailRoutesController;
  List<ModuleData>? _moduleInfo;
  bool rutaEmpresarial = true;
  bool carroCompartido = true;
  late bool isUserInZone;
  late Position position;
  String rutaEmpresarialName = "";
  String carroCompartidoName = "";
  bool isVisible = true;
  bool _hasMarkerInitialized = false;
  bool _mapReady = false;
  late GoogleMapController _mapController;
  late final CustomDialogs dialogs;

  @override
  void initState() {
    super.initState();
    _infoDetailRoutesController = ref.read(infoDetailRoutesControllerProvider);
    _module = ref.read(moduleControllerProvider);
    dialogs = CustomDialogs(context: context);
    _loadModuleInfo();
  }

  Future<void> _loadModuleInfo() async {
    isUserInZone = await UserDataPrefs().getIsUserInZone();

    int maxRetries = 3; // Número máximo de intentos
    int retryCount = 0;
    bool success = false;

    while (retryCount < maxRetries && !success) {
      final module = await _module.getModuleController();

      if (module?.data != null) {
        setState(() {
          _moduleInfo = module?.data;

          // Validar y asignar valores solo si _moduleInfo tiene datos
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
        success = true; // Salir del bucle si la consulta fue exitosa
      } else {
        retryCount++;
        if (retryCount < maxRetries) {
          await Future.delayed(
              const Duration(seconds: 2)); // Esperar antes de reintentar
        }
      }
    }

    if (!success) {
      // Manejo del caso en que todos los intentos fallaron
      setState(() {
        _moduleInfo = [];
        rutaEmpresarial = false;
        rutaEmpresarialName = "Sin datos";
        carroCompartidoName = "Sin datos";
        carroCompartido = false;
      });

      // Opcional: Mostrar un mensaje de error al usuario
      dialogs.errorAlert(
        title: "Upps",
        description: AppLocalizations.of(context)!.somethingWentWrong,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Stack(
      children: [
        SafeArea(
          child: FutureBuilder<List<dynamic>>(
            future: Future.wait(
                [widget.futureCategoryClaims, widget.futureCategorySuggested]),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: FullScreenLoader());
              }

              if (snapshot.hasError || !snapshot.hasData) {
                return _buildErrorScreen();
              }

              final List<CategoryClaimsModel> category = snapshot.data![0];
              final List<VehicleSuggestedModel> suggested = snapshot.data![1];

              return Column(
                children: [
                  _buildAppBar(),
                  Expanded(child: _buildMapView(category, suggested)),
                  _buildBottomSheetListVehicle(category, suggested),
                ],
              );
            },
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
    ));
  }

  Widget _buildErrorScreen() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 60, color: Colors.red),
          const SizedBox(height: 20),
          Text(AppLocalizations.of(context)!.somethingWentWrong,
              textAlign: TextAlign.center),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: Text(AppLocalizations.of(context)!.retry),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(15, 30, 15, 10),
      child: Column(
        children: [
          CustomTextfielInfo(
              iconData: 'assets/images/Solid.png',
              title: widget.direccionOrigen.text,
              subtitle: AppLocalizations.of(context)!.startingPoint),
          const SizedBox(height: 10),
          CustomTextfielInfo(
              iconData: 'assets/images/Solid.png',
              title: widget.direccionDestino.text,
              subtitle: AppLocalizations.of(context)!.destination),
        ],
      ),
    );
  }

// este metodo muestra toda la vista del mapa
  Widget _buildMapView(
      List<CategoryClaimsModel> data, List<VehicleSuggestedModel> suggested) {
    return GoogleMap(
      myLocationButtonEnabled: false,
      myLocationEnabled: true,
      mapToolbarEnabled: false,
      zoomControlsEnabled: false,
      initialCameraPosition:
          ref.watch(locationProvider.notifier).state.initialCameraPosition,
      onMapCreated: (GoogleMapController controller) async {
        _mapController = controller;
        _mapReady = true;

        final position = await ref
            .read(locationProvider.notifier)
            .state
            .getMyCurrentLocation();

        moveMapCamera(
          LatLng(position.latitude, position.longitude),
        );
      },
    );
  }

  void moveMapCamera(LatLng target, {double zoom = 16, double bearing = 0}) {
    if (!_mapReady) return;

    final newCameraPosition =
        CameraPosition(target: target, zoom: zoom, bearing: bearing);

    _mapController.animateCamera(
      CameraUpdate.newCameraPosition(newCameraPosition),
    );
  }

  Future<void> selectedVehicle(
      String vehicle,
      String urlIconData,
      bool isShared,
      String? typeVehicleData,
      String? typeVehicleId,
      double? vehiclePoints) async {
    setState(() {
      isLoading = true; // Inicia la carga
    });
    try {
      final route = await _fetchRouteInfo(vehicle);
      if (route == null) {
        _showErrorDialog(
          "¡Ups!",
          AppLocalizations.of(context)!.somethingWentWrong,
        );
        return;
      }

      final emissions =
          await _fetchEmissions(route.data.distanceKilometers, typeVehicleId);
      if (emissions == null) {
        _showErrorDialog(
          "¡Ups!",
          AppLocalizations.of(context)!.somethingWentWrong,
        );
        return;
      }

      // Navegar a la pantalla de detalles del viaje
      if (mounted) {
        await Navigator.push(
          context,
          MaterialPageRoute(builder: (context) {
            ref.watch(navigationProvider.notifier).setDestination(
                  TripLocationLatLong(
                      adress: widget.direccionDestino.text,
                      latitude: widget.latitudDestino,
                      longitude: widget.longitudDestino),
                  vehicleData.toString(),
                );
            return TripTransportDetails(
              futureCategoryClaims: widget.futureCategoryClaims,
              futureCategorySuggested: widget.futureCategorySuggested,
              direccionOrigen: widget.direccionOrigen,
              direccionDestino: widget.direccionDestino,
              latitudOrigen: widget.latitudOrigen,
              latitudDestino: widget.latitudDestino,
              longitudOrigen: widget.longitudOrigen,
              longitudDestino: widget.longitudDestino,
              routeInfo: route, // Pasamos la ruta
              emissionsSimulation: emissions, // Pasamos las emisiones
              vehicleData: typeVehicleData,
              vehicleId: typeVehicleId,
              transportPoints: vehiclePoints,
              isShared: isShared,
              urlIconData: urlIconData,
            );
          }),
        );
      }
    } catch (e) {
      _showErrorDialog(
        "¡Ups!",
        AppLocalizations.of(context)!.somethingWentWrong,
      );
    } finally {
      setState(() => isLoading = false);
    }
  }

  Future<Routes?> _fetchRouteInfo(String vehicle) async =>
      await _infoDetailRoutesController.getDetailRouteInformation(
        origin: LatLng(widget.latitudOrigen, widget.longitudOrigen),
        destination: LatLng(widget.latitudDestino, widget.longitudDestino),
        transportType: vehicle,
        context: context,
      );

  Future<EmissionsSimulation?> _fetchEmissions(
      double distance, String? typeVehicleId) async {
    if (typeVehicleId == null) return null;
    return await _infoDetailRoutesController.getEmissionsController(
        kilometers: distance, transportType: typeVehicleId);
  }

  /// Muestra un diálogo de error en caso de fallo
  void _showErrorDialog(String title, String description) {
    dialogs.errorAlert(
      title: title,
      description: description,
    );
  }

//ruta empresarial
  showMyBottomSheet(BuildContext context) async {
    await showModalBottomSheet(
      backgroundColor: Colors.transparent,
      barrierColor: Colors.transparent,
      showDragHandle: false,
      context: context,
      builder: (BuildContext context) {
        return Container(
          constraints: const BoxConstraints(
            maxHeight: 900, // Altura máxima del BottomSheet
          ),
          child: const Center(child: BusList()),
        );
      },
    );
  }

//contenedor en la parte inferior de la vista con listado de vehiculos para seleccionar
  Widget _buildBottomSheetListVehicle(
      List<CategoryClaimsModel> data, List<VehicleSuggestedModel> suggested) {
    final Responsive responsive = Responsive.fromContext(context);

    // Alturas responsivas
    final double expandedHeight = responsive.hp(45); // altura grande
    final double collapsedHeight = responsive.hp(15); // altura mínima

    if (!_hasMarkerInitialized) {
      Future.microtask(() {
        setState(() {
          _hasMarkerInitialized = true;
        });
        ref.read(navigationProvider.notifier).addDestinationMarker(
            LatLng(widget.latitudDestino, widget.longitudDestino));
      });
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      height: isVisible ? expandedHeight : collapsedHeight,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, -2))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Cabecera del BottomSheet con botón para expandir/colapsar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Visibility(
                  visible: isVisible,
                  child: IconButton(
                    icon: const Icon(
                      Icons.arrow_back,
                      color: Color(0xFF003087),
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
                Expanded(
                  child: TextButton(
                    onPressed: () {
                      setState(() {
                        isVisible = !isVisible;
                      });
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          isVisible
                              ? AppLocalizations.of(context)!
                                  .trip_transport_menu_show_map_text
                              : AppLocalizations.of(context)!
                                  .trip_transport_menu_show_trip_information_text,
                          style: const TextStyle(color: Color(0xFF0099FF)),
                        ),
                        const SizedBox(width: 8),
                        Icon(
                          isVisible
                              ? Icons.keyboard_arrow_down_sharp
                              : Icons.keyboard_arrow_up_sharp,
                          color: const Color(0xFF0099FF),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),

          // Contenido completo visible solo si está expandido
          if (isVisible)
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CustomText(
                      text: AppLocalizations.of(context)!.recommendDistance,
                      fontSize: 1.6,
                      textColor: const Color(0xFF003087),
                      isBold: true,
                    ),
                    _buildListVehicle(data, suggested),
                    const SizedBox(height: 10),
                    Visibility(
                      visible: isUserInZone && carroCompartido,
                      child: CustomButtonTransport(
                          buttonText: carroCompartidoName,
                          iconData: 'assets/icons/carpooling_L.svg',
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) {
                                  return TripCarpoolingDriversList(
                                    longitudDestino: widget.longitudDestino,
                                    direccionOrigen:
                                        widget.direccionOrigen.text,
                                    direccionDestino:
                                        widget.direccionDestino.text,
                                    latitudOrigen: widget.latitudOrigen,
                                    latitudDestino: widget.latitudDestino,
                                    longitudOrigen: widget.longitudOrigen,
                                  );
                                },
                              ),
                            );
                          }),
                    ),
                    const SizedBox(height: 15),
                    Visibility(
                        visible: isUserInZone && rutaEmpresarial,
                        child: CustomButtonTransport(
                            buttonText: rutaEmpresarialName,
                            iconData: 'assets/icons/bussinesRoute.svg',
                            onPressed: () async {
                              showMyBottomSheet(context);
                            })),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  /// Construye la lista de vehículos disponibles y sugeridos
  Widget _buildListVehicle(
      List<CategoryClaimsModel> data, List<VehicleSuggestedModel> suggested) {
    final Responsive responsive = Responsive.fromContext(context);
    List<Widget> vehicles = [];
    List<Widget> suggestedVehicles = [];
    for (var vehicle in data) {
      bool isSuggested =
          vehicle.vehicleCategory == suggested[0].vehicleCategory;
      var vehicleWidget = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: responsive.dp(1)),
          if (vehicle.vehicleTypes.length > 1)
            ExpandableButton(
              buttonText: vehicle.vehicleCategory,
              iconData: 'assets/icons/${vehicle.urlIcon}',
              isSuggested: isSuggested,
              additionalContent: vehicle,
              onPressed: (selectedIndex) {
                selectedVehicle(
                    vehicle.travelMode,
                    vehicle.urlIcon,
                    vehicle.isShared,
                    vehicle.vehicleTypes[selectedIndex].transportationName,
                    vehicle.vehicleTypes[selectedIndex].vehicleTypeId,
                    vehicle.vehicleTypes[selectedIndex].transportationPoints);

                setState(() {
                  selectTransportId =
                      vehicle.vehicleTypes[selectedIndex].vehicleTypeId;
                });
              },
              selectedId: selectTransportId,
            )
          else if (vehicle.vehicleTypes.isNotEmpty)
            CustomButtonTransport(
              buttonText: vehicle.vehicleCategory,
              iconData: 'assets/icons/${vehicle.urlIcon}',
              isSuggested: isSuggested,
              onPressed: () {
                selectedVehicle(
                    vehicle.travelMode,
                    vehicle.urlIcon,
                    vehicle.isShared,
                    vehicle.vehicleCategory,
                    vehicle.vehicleTypes[0].vehicleTypeId,
                    vehicle.vehicleTypes[0].transportationPoints);
              },
            ),
          const SizedBox(height: 10),
        ],
      );

      if (isSuggested) {
        suggestedVehicles.add(vehicleWidget);
      } else {
        vehicles.add(vehicleWidget);
      }
    }

    // Concatenar sugeridos primero
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 10),
        ...suggestedVehicles,
        ...vehicles,
      ],
    );
  }
}
