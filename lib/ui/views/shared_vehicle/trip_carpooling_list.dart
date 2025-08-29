import 'dart:developer';
import 'package:appimotion_plus/controllers/employees/vehicle_model_controller.dart';
import 'package:appimotion_plus/controllers/manegement/category_controller.dart';
import 'package:appimotion_plus/models/manegement/category_model.dart';
import 'package:appimotion_plus/models/trips/routes_model.dart';
import 'package:appimotion_plus/models/employees/vehicle_model.dart';
import 'package:appimotion_plus/ui/views/shared_vehicle/register_vehicle.dart';
import 'package:appimotion_plus/ui/views/shared_vehicle/update_vehicle.dart';
import 'package:appimotion_plus/ui/widgets/custom_card_carpooling_list.dart';
import 'package:appimotion_plus/ui/views/shared_vehicle/widgets/custom_dialog_starroute.dart';
import 'package:appimotion_plus/ui/widgets/custom_icon_button_img.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_dialogs.dart';
import 'package:appimotion_plus/ui/widgets/plance_listtile_generic_jump.dart';
import 'package:appimotion_plus/utils/responsive.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';

/// Clase `TripcarpoolingList`.
///
/// Este widget muestra una lista de vehículos disponibles para viajes compartidos, permitiendo al usuario seleccionar, actualizar o eliminar un vehículo, así como iniciar un viaje.
///
/// ### Características:
/// - Muestra una lista de vehículos registrados.
/// - Permite eliminar o actualizar un vehículo.
/// - Integra un botón para iniciar un viaje con el vehículo seleccionado.
/// - Proporciona un botón para registrar un nuevo vehículo.
/// - Carga dinámicamente las categorías y tipos de vehículos.
///
/// ### Parámetros:
/// - **`tripDuration`**: Duración del viaje en minutos.
/// - **`routeInfo`**: Información de la ruta, incluyendo distancia y puntos.
/// - **`points`**: Puntos asociados al viaje.
/// - **`vehicleTypeId`**: Identificador del tipo de vehículo.
/// - **`direccionOrigen`**: Dirección de origen del viaje.
/// - **`latitudOrigen`**: Latitud del origen.
/// - **`longitudOrigen`**: Longitud del origen.
/// - **`direccionDestino`**: Dirección de destino del viaje.
/// - **`latitudDestino`**: Latitud del destino.
/// - **`longitudDestino`**: Longitud del destino.
///
/// ### Ejemplo de uso:
/// ```dart
/// TripcarpoolingList(
///   tripDuration: 45,
///   routeInfo: routeData,
///   points: "10",
///   vehicleTypeId: "12345",
///   direccionOrigen: "Calle 123",
///   latitudOrigen: 4.12345,
///   longitudOrigen: -74.12345,
///   direccionDestino: "Avenida 456",
///   latitudDestino: 4.54321,
///   longitudDestino: -74.54321,
/// )
/// ```

class TripcarpoolingList extends ConsumerStatefulWidget {
  final int tripDuration;
  final Routes? routeInfo;
  final String points;
  final String vehicleTypeId;
  final String direccionOrigen;
  final double latitudOrigen;
  final double longitudOrigen;
  final String direccionDestino;
  final double latitudDestino;
  final double longitudDestino;
  const TripcarpoolingList({
    super.key,
    required this.tripDuration,
    required this.routeInfo,
    required this.points,
    required this.vehicleTypeId,
    required this.direccionOrigen,
    required this.latitudOrigen,
    required this.longitudOrigen,
    required this.direccionDestino,
    required this.latitudDestino,
    required this.longitudDestino,
  });

  @override
  ConsumerState<TripcarpoolingList> createState() => _TripcarpoolingList();
}

class _TripcarpoolingList extends ConsumerState<TripcarpoolingList> {
  late final VehicleController _getVehicleController;
  late final CategoryController _categoryController;
  late final CustomDialogs dialogs;
  List<VehicleModel> _listVehicles = [];
  List<VehicleTypeModel> _vehicle = [];
  String filtro = "";

  @override
  void initState() {
    super.initState();
    _categoryController = ref.read(categoryControllerProvider);
    dialogs = CustomDialogs(context: context);
    _getVehicleController = ref.read(vehicleControllerProvider);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadCategories();
    });
  }

  Future<void> _loadCategories() async {
    try {
      final List<VehicleTypeModel> vehicleType =
          await _categoryController.vehicleVerifyClaimsController();

      setState(() {
        _vehicle = vehicleType;
      });

      await _loadVehicleType();
    } catch (e) {
      log('Error loading categories: $e');
    }
  }

  Future<void> _loadVehicleType() async {
    try {
      final List<VehicleModel> vehicleType =
          await _getVehicleController.getAllVehiclesAll();
      setState(() {
        _listVehicles = vehicleType;
        filtro = _findTransportationNameById(widget.vehicleTypeId);
      });
    } catch (e) {
      log('Error loading vehicles: $e');
    }
  }

  String _findTransportationNameById(String vehicleTypeId) {
    for (VehicleTypeModel vehicleType in _vehicle) {
      if (vehicleType.vehicleTypeId == vehicleTypeId) {
        return vehicleType.transportationName;
      }
    }
    return "ID no encontrado";
  }

  @override
  Widget build(BuildContext context) {
    final Responsive responsive = Responsive.fromContext(context);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        foregroundColor: const Color(0xFF003087),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.of(context).pop(false);
          },
        ),
        title: CustomText(
          text: AppLocalizations.of(context)!.myvehicles,
          fontSize: 2.5,
          isBold: false,
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.only(left: responsive.wp(6)),
            height: responsive.hp(3),
            child: CustomText(
              text:
                  AppLocalizations.of(context)!.choosethevehicleyouwillusetoday,
              fontSize: responsive.hp(0.25),
              textColor: const Color.fromARGB(255, 57, 56, 56),
            ),
          ),
          SizedBox(
            height: responsive.hp(70),
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: _listVehicles.length,
              itemBuilder: (context, index) {
                final vehicle = _listVehicles[index];
                if (vehicle.usualTransportation.transportationId ==
                    vehicle.usualTransportation.transportationId) {
                  return CustomCarCarpoolingList(
                    // elimina el vehiculo
                    onPressedPri: () async {
                      await _getVehicleController.deleteVehicle(
                          vehicleId: vehicle.vehicleId.toString());

                      setState(() {
                        _loadCategories();
                      });
                    },
                    // actualiza el vehiculo
                    onPressedSec: () async {
                      var success = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => UpdateVehicle(
                            vehicleModelUpdate: vehicle,
                          ),
                        ),
                      );

                      if (success) {
                        dialogs.approvedAlert(
                          //title: "OK",
                          description:
                              AppLocalizations.of(context)!.updatedvehicle,
                        );

                        await _loadCategories();
                        setState(() {});
                      }
                    },
                    header: PlanceListTileGenericJump(
                      sizeTitle: 2.3,
                      sizeSubTitle: 1.9,
                      mainText: '${vehicle.brand} ${vehicle.color}',
                      plate: vehicle.plate,
                      typeVehicule: "",
                      leadingIcon: Padding(
                        padding: const EdgeInsets.only(bottom: 25),
                        child: SvgPicture.asset(
                          'assets/icons/vehicle.svg',
                          width: 22,
                        ),
                      ),
                      trailingIcon: Padding(
                        padding: const EdgeInsets.only(bottom: 30),
                        child: CustomIconButtonImg(
                          onPressed: () async {
                            showSimpleDialogStarRoute(
                                context: context,
                                routeInfo: widget.routeInfo,
                                brand: vehicle.brand,
                                plate: vehicle.plate,
                                color: vehicle.color,
                                tripDuration: widget.tripDuration,
                                points: widget.points,
                                vehicleId: vehicle.vehicleId.toString(),
                                direccionOrigen: widget.direccionOrigen,
                                latitudOrigen: widget.latitudOrigen,
                                longitudOrigen: widget.longitudOrigen,
                                direccionDestino: widget.direccionDestino,
                                latitudDestino: widget.latitudDestino,
                                longitudDestino: widget.longitudDestino,
                                slot: vehicle.numberOfSeats);
                          },
                          svgPath: 'assets/icons/Go_small.svg',
                          iconColor: const Color.fromARGB(255, 254, 80, 0),
                          size: 38,
                        ),
                      ),
                    ),
                    body: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            CustomText(
                              text: vehicle
                                  .usualTransportation.transportationName,
                              fontSize: 1.5,
                              isBold: false,
                              textColor:
                                  const Color.fromARGB(255, 35, 167, 255),
                            ),
                            const CustomText(
                              text: "  ",
                              fontSize: 1.5,
                              isBold: false,
                              textColor: Color.fromARGB(255, 35, 167, 255),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            CustomText(
                              text:
                                  AppLocalizations.of(context)!.availableslots,
                              fontSize: 1.5,
                              isBold: false,
                              textColor:
                                  const Color.fromARGB(255, 35, 167, 255),
                            ),
                            CustomText(
                              text:
                                  '${vehicle.numberOfSeats} ${AppLocalizations.of(context)!.slots}',
                              fontSize: 1.5,
                              isBold: false,
                              textColor:
                                  const Color.fromARGB(255, 35, 167, 255),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                } else {
                  return const SizedBox();
                }
              },
            ),
          ),
          SizedBox(
            height: responsive.hp(10),
            child: Align(
              alignment: Alignment.center,
              child: TextButton(
                onPressed: () async {
                  var success = await Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => RegisterVehicle(
                                id: widget.vehicleTypeId,
                              )));

                  if (success) {
                    dialogs.approvedAlert(
                      //title: "OK",
                      description:
                          AppLocalizations.of(context)!.registervehicle,
                    );

                    await _loadVehicleType();
                    setState(() {});
                  }
                },
                child: CustomText(
                  isUnderlined: true,
                  text: AppLocalizations.of(context)!.addsanothervehicle,
                  fontSize: responsive.hp(0.25),
                  textColor: const Color.fromARGB(255, 57, 56, 56),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
