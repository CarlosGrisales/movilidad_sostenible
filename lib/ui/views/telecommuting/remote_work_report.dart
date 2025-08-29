import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/controllers/routes/trip_teleworking_controller.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/utils/helpers/hours_centralizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:intl/intl.dart';
import 'widgets/customtime_picker.dart';
import 'widgets/custom_hours_rest.dart';
import 'widgets/custom_remote_work_shedule.dart';

/// Clase `RemoteWorkReport`.
///
/// Este widget permite al usuario reportar teletrabajo, seleccionando horas de inicio, fin, y descanso.
///
/// ### Características:
/// - Permite seleccionar horas de inicio y fin del teletrabajo.
/// - Calcula automáticamente las horas totales y los puntos obtenidos.
/// - Incluye la opción de jornada completa con valores predefinidos.
/// - Muestra un mensaje de error si los datos ingresados no son válidos.
///

class RemoteWorkReport extends ConsumerStatefulWidget {
  const RemoteWorkReport({Key? key}) : super(key: key);

  @override
  ConsumerState<RemoteWorkReport> createState() => _RemoteWorkReportState();
}

class _RemoteWorkReportState extends ConsumerState<RemoteWorkReport> {
  late final TeleworkingTripController _tripController;

  double _points = 0;
  TimeOfDay? _startTime = TimeOfDay.now();
  TimeOfDay? _endTime = TimeOfDay.now();
  int _restHours = 0;
  bool _isFullDayChecked = false;

  @override
  void initState() {
    super.initState();
    _tripController = ref.read(tripTeleworkingControllerProvider);
    _initGetPoints();
  }

  Future<void> _initGetPoints() async {
    _points = (await _tripController.getpointsController())!;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _Header(onBack: () => Navigator.of(context).pop(true)),
            const SizedBox(height: 40),
            _RemoteWorkSchedule(
              startTime: _startTime,
              endTime: _endTime,
              restHours: _restHours,
              isFullDayChecked: _isFullDayChecked,
              points: _points,
              onStartTimeChanged: (newTime) =>
                  setState(() => _startTime = newTime),
              onEndTimeChanged: (newTime) => setState(() => _endTime = newTime),
              onRestHoursChanged: (value) => setState(() => _restHours = value),
              onFullDayCheckedChanged: (value) => setState(() {
                _isFullDayChecked = value ?? false;
                if (_isFullDayChecked) {
                  _startTime = const TimeOfDay(hour: 8, minute: 0);
                  _endTime = const TimeOfDay(hour: 17, minute: 0);
                  _restHours = 1;
                } else {
                  _startTime = TimeOfDay.now();
                  _endTime = TimeOfDay.now();
                  _restHours = 0;
                }
              }),
              onSubmit: _handleSubmit,
            ),
          ],
        ),
      ),
    );
  }

  void _handleSubmit() async {
    if (_calculateTotalHoursValue() > 0 &&
        _endTime != null &&
        _startTime != null) {
      String timeZone = await FlutterTimezone.getLocalTimezone();
      DateTime startDateTime = DateTime(
        DateTime.now().year,
        DateTime.now().month,
        DateTime.now().day,
        _startTime!.hour,
        _startTime!.minute,
      );
      DateTime endDateTime = DateTime(
        DateTime.now().year,
        DateTime.now().month,
        DateTime.now().day,
        _endTime!.hour,
        _endTime!.minute,
      );

      if (endDateTime.isAfter(startDateTime)) {
        await _tripController.createTeleworkingController(
          dateTimeEnd:
              HoursCentralization.convertirAUTC(endDateTime.toString()),
          dateTimeStart:
              HoursCentralization.convertirAUTC(startDateTime.toString()),
          tripDuration: _calculateTotalHoursValue(),
          tripType: 0,
          timeZone: timeZone,
          totalHours: _calculateTotalHoursValue(),
          fechaActual: DateFormat('dd-MM-yyyy').format(DateTime.now()),
          endTime: _endTime,
          startTime: _startTime,
        );
      }
    } else {
      _showErrorDialog(context, AppLocalizations.of(context)!.totalhourscannot);
    }
  }

  void _showErrorDialog(BuildContext context, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Error'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  double _calculateTotalHoursValue() {
    if (_startTime != null && _endTime != null && _restHours >= 0) {
      final int startMinutes = _startTime!.hour * 60 + _startTime!.minute;
      final int endMinutes = _endTime!.hour * 60 + _endTime!.minute;
      double totalMinutes = endMinutes - startMinutes - (_restHours * 60);
      return totalMinutes > 0 ? totalMinutes / 60 : 0;
    }
    return 0;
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
            text: AppLocalizations.of(context)!.global_telecommuting_text,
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

class _RemoteWorkSchedule extends StatelessWidget {
  final TimeOfDay? startTime;
  final TimeOfDay? endTime;
  final int restHours;
  final bool isFullDayChecked;
  final double points;
  final ValueChanged<TimeOfDay> onStartTimeChanged;
  final ValueChanged<TimeOfDay> onEndTimeChanged;
  final ValueChanged<int> onRestHoursChanged;
  final ValueChanged<bool?> onFullDayCheckedChanged;
  final VoidCallback onSubmit;

  const _RemoteWorkSchedule({
    required this.startTime,
    required this.endTime,
    required this.restHours,
    required this.isFullDayChecked,
    required this.points,
    required this.onStartTimeChanged,
    required this.onEndTimeChanged,
    required this.onRestHoursChanged,
    required this.onFullDayCheckedChanged,
    required this.onSubmit,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return RemoteWorkSchedule(
      textoUno: _calculatePoints(_calculateTotalHoursValue(), points),
      textoDos: AppLocalizations.of(context)!.points,
      totalHours: isFullDayChecked
          ? AppLocalizations.of(context)!.remote_work_report_full_time_text
          : "${_calculateTotalHoursValue()} ${AppLocalizations.of(context)!.hours}",
      body: Column(
        children: [
          CustomTimePicker(
            key: const Key('start_time_picker'),
            label: AppLocalizations.of(context)!.begin,
            selectedTime: startTime,
            onTimeSelected: onStartTimeChanged,
            enabled: !isFullDayChecked, // Deshabilitar si jornada completa
          ),
          RestHoursFormField(
            key: const Key('rest_hours_field'),
            restHours: restHours,
            onChanged: onRestHoursChanged,
          ),
          CustomTimePicker(
            key: const Key('end_time_picker'),
            label: AppLocalizations.of(context)!.finish,
            selectedTime: endTime,
            onTimeSelected: onEndTimeChanged,
            enabled: !isFullDayChecked, // Deshabilitar si jornada completa
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomText(
                text: AppLocalizations.of(context)!
                    .remote_work_report_full_time_text,
                fontSize: 1.7,
                isBold: true,
              ),
              Checkbox(
                value: isFullDayChecked,
                onChanged: onFullDayCheckedChanged,
              ),
            ],
          ),
        ],
      ),
      onPressed: onSubmit,
    );
  }

  double _calculateTotalHoursValue() {
    if (startTime != null && endTime != null && restHours >= 0) {
      final int startMinutes = startTime!.hour * 60 + startTime!.minute;
      final int endMinutes = endTime!.hour * 60 + endTime!.minute;

      // Calcular la diferencia total en minutos
      double totalMinutes = endMinutes - startMinutes - (restHours * 60);

      // Asegurarse de que el resultado no sea negativo
      if (totalMinutes <= 0) {
        return 0;
      }

      // Convertir minutos a horas
      double totalHours = totalMinutes / 60;

      // Limitar a 2 decimales
      return double.parse(totalHours.toStringAsFixed(2));
    }
    return 0;
  }

  String _calculatePoints(double totalHours, double points) {
    return totalHours <= 8
        ? '+${(totalHours * (points / 8)).toStringAsFixed(2)}'
        : '+${(8 * (points / 8)).toStringAsFixed(2)}';
  }
}
