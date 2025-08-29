import 'package:appimotion_plus/config/routers/app_router.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/controllers/routes/trip_teleworking_controller.dart';
import 'package:appimotion_plus/ui/views/star_trip/trip_transport_finish.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/ui/views/telecommuting/widgets/custom_modifiable_svg.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_dialogs.dart';
import 'package:appimotion_plus/utils/helpers/hours_centralizations.dart';

/// Clase `RemoteWorkList`.
///
/// Este widget muestra una lista de reportes de teletrabajo, permitiendo al usuario cancelar o finalizar un reporte.
///
/// ### Características:
/// - Obtiene y muestra una lista de reportes de teletrabajo.
/// - Permite cancelar o finalizar un reporte de teletrabajo.
/// - Muestra un mensaje de error si no se puede completar el teletrabajo.
///

class RemoteWorkList extends ConsumerStatefulWidget {
  const RemoteWorkList({Key? key}) : super(key: key);

  @override
  ConsumerState<RemoteWorkList> createState() => _RemoteWorkListState();
}

class _RemoteWorkListState extends ConsumerState<RemoteWorkList> {
  List<dynamic>? reportTeleworking;
  late final TeleworkingTripController _tripController;
  late final AppLocalizations _localizations;
  late final CustomNavigator _navigator;

  @override
  void initState() {
    super.initState();

    _tripController = ref.read(tripTeleworkingControllerProvider);
    _navigator = ref.read(customNavigatorProvider);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _localizations = AppLocalizations.of(context)!;
      _fetchRemoteWorkList();
    });
  }

  void _fetchRemoteWorkList() async {
    reportTeleworking = await _tripController.getListTeleworkingController();
    setState(() {});
  }

  Future<void> _cancelTelework(String tripId) async {
    final success = await _tripController.cancelTeleworkingController(tripId);
    if (!success) return;
    _fetchRemoteWorkList();
  }

  Future<void> _finishTelework(String tripId, String dateTimeEnd) async {
    final parsedEndDate = DateFormat('dd/MM/yyyy HH:mm').parse(dateTimeEnd);
    if (parsedEndDate.isBefore(DateTime.now())) {
      final tripIndicator =
          await _tripController.finishTeleworkingController(tripId, 0);
      if (tripIndicator == null) return;
      _navigator.push(TripTransportFinish(
        tripIndicators: tripIndicator,
        vehicle: _localizations.global_telecommuting_text,
      ));
    } else {
      _showErrorDialog(
        _localizations.notice,
        _localizations.youcannotcompletetelecommuting,
      );
    }
  }

  void _showErrorDialog(String title, String description) {
    CustomDialogs(context: context).errorAlert(
      title: title,
      description: description,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Header(onBack: () => Navigator.of(context).pop(true)),
          Expanded(
            child: reportTeleworking == null || reportTeleworking!.isEmpty
                ? Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Center(
                      child: CustomText(
                        text:
                            AppLocalizations.of(context)!.atpendingrequeststele,
                        fontSize: 1.8,
                        textColor: Colors.blue,
                        maxLines: 2,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  )
                : _TripList(
                    trips: reportTeleworking!,
                    onCancel: _cancelTelework,
                    onFinish: _finishTelework,
                  ),
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final VoidCallback onBack;

  const _Header({required this.onBack, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 50),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: onBack,
            icon: const Icon(Icons.arrow_back, color: Color(0xFF003087)),
          ),
          CustomText(
            text: AppLocalizations.of(context)!.mytelecommuniting,
            fontSize: 2.7,
            isBold: true,
            textColor: const Color(0xFF003087),
            textAlign: TextAlign.center,
          ),
          const SizedBox(width: 48),
        ],
      ),
    );
  }
}

class _TripList extends StatelessWidget {
  final List<dynamic> trips;
  final ValueChanged<String> onCancel;
  final Function(String, String) onFinish;

  const _TripList({
    required this.trips,
    required this.onCancel,
    required this.onFinish,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: trips.length,
      itemBuilder: (context, index) {
        final trip = trips[index];
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 15),
          child: SizedBox(
            height: 200,
            child: Stack(
              children: [
                SizedBox(
                  height: 170,
                  child: Card(
                    color: Colors.white,
                    elevation: 4,
                    margin: const EdgeInsets.all(8),
                    shape: RoundedRectangleBorder(
                      side: const BorderSide(color: Colors.blue, width: 1),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Center(
                            child: CustomText(
                              text:
                                  "${AppLocalizations.of(context)!.global_telecommuting_text} ${index + 1}",
                              fontSize: 2.0,
                              textColor: const Color(0xFF0099FF),
                            ),
                          ),
                          const SizedBox(height: 12),
                          ModifiableSVGWidget(
                            svgPath1: 'assets/icons/Telecommuting.svg',
                            svgPath2: 'assets/icons/Telecommuting.svg',
                            text1: AppLocalizations.of(context)!.begin,
                            text2: AppLocalizations.of(context)!.finish,
                            text3: HoursCentralization.convertDateTimeTo12Hours(
                                trip['dateTimeStart']),
                            text4: HoursCentralization.convertDateTimeTo12Hours(
                                trip['dateTimeEnd']),
                            isRequiredDates: true,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 108,
                  right: 15,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      GestureDetector(
                        key: const Key('cancel_trip_button'),
                        onTap: () => onCancel(trip['id']),
                        child: SvgPicture.asset(
                          'assets/icons/Line_delete_40.svg',
                          height: 80,
                        ),
                      ),
                      const SizedBox(width: 4),
                      GestureDetector(
                        key: const Key('finish_trip_button'),
                        onTap: () => onFinish(trip['id'], trip['dateTimeEnd']),
                        child: SvgPicture.asset(
                          'assets/icons/Solid_check_55.svg',
                          height: 70,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
