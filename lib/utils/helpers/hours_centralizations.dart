import 'dart:core';
import 'package:intl/intl.dart';

/// Clase `HoursCentralization`.
///
/// Esta clase contiene métodos estáticos para manipular y formatear fechas y horas.
sealed class HoursCentralization {
  /// Ajusta una fecha a la zona horaria local y la retorna en formato ISO 8601.
  ///
  /// ### Parámetros:
  /// - **`fecha`**: Fecha en formato ISO 8601.
  ///
  /// ### Retorno:
  /// - Una cadena con la fecha ajustada a la zona horaria local.
  static String ajustarFecha(String fecha) {
    DateTime fechaEntrada = DateTime.parse(fecha);
    Duration diferenciaHoraria = DateTime.now().timeZoneOffset;
    DateTime fechaAjustada = fechaEntrada.subtract(diferenciaHoraria);
    String fechaISO8601 = fechaAjustada.toIso8601String();
    String signo = diferenciaHoraria.isNegative ? "-" : "+";
    String diferenciaHorariaString =
        "$signo${diferenciaHoraria.inHours.abs().toString().padLeft(2, '0')}:${(diferenciaHoraria.inMinutes.abs() % 60).toString().padLeft(2, '0')}";
    return "${fechaISO8601.substring(0, fechaISO8601.length - 1)}$diferenciaHorariaString";
  }

  /// Convierte una fecha a UTC y la retorna en formato ISO 8601.
  ///
  /// ### Parámetros:
  /// - **`fecha`**: Fecha en formato ISO 8601.
  ///
  /// ### Retorno:
  /// - Una cadena con la fecha en formato UTC.
  static String convertirAUTC(String fecha) {
    DateTime fechaEntrada = DateTime.parse(fecha);
    DateTime fechaUTC = fechaEntrada.toUtc();
    return fechaUTC.toIso8601String().split('Z')[0];
  }

  /// Ajusta una fecha a la zona horaria local y la retorna en formato ISO 8601.
  ///
  /// ### Parámetros:
  /// - **`fecha`**: Fecha en formato ISO 8601.
  ///
  /// ### Retorno:
  /// - Una cadena con la fecha ajustada a la zona horaria local.
  static String ajustarFechaLocal(String fecha) {
    DateTime currentDate = DateTime.parse(fecha);
    Duration timeDifference = currentDate.timeZoneOffset;
    String sign = timeDifference.isNegative ? "-" : "+";
    String timeDifferenceString =
        "$sign${timeDifference.inHours.abs().toString().padLeft(2, '0')}:${(timeDifference.inMinutes.abs() % 60).toString().padLeft(2, '0')}";
    String dateISO8601 = currentDate.toIso8601String();
    return "${dateISO8601.substring(0, dateISO8601.length - 1)}$timeDifferenceString";
  }

  /// Obtiene la fecha y hora actual en UTC.
  ///
  /// ### Retorno:
  /// - Una cadena con la fecha y hora actual en formato ISO 8601.
  static String getCurrentUtcNow() {
    DateTime currentDate = DateTime.now().toUtc();
    return currentDate.toIso8601String();
  }

  /// Ajusta la fecha actual sumando un número de minutos y la retorna en UTC.
  ///
  /// ### Parámetros:
  /// - **`minutos`**: Minutos a sumar a la fecha actual.
  ///
  /// ### Retorno:
  /// - Una cadena con la fecha ajustada en formato ISO 8601.
  static String adjustDateFromNow(int minutos) {
    DateTime currentDate = DateTime.now().toUtc();
    DateTime adjustDate = currentDate.add(Duration(minutes: minutos));
    return adjustDate.toIso8601String();
  }

  /// Agrega el offset de la zona horaria local a una fecha.
  ///
  /// ### Parámetros:
  /// - **`receivedDateTimeString`**: Fecha en formato ISO 8601.
  ///
  /// ### Retorno:
  /// - Una cadena con la fecha ajustada con el offset local.
  static String addOffset(String receivedDateTimeString) {
    Duration offset = DateTime.now().timeZoneOffset;
    String sign = offset.isNegative ? "-" : "+";
    String offsetHours = (offset.inHours.abs()).toString().padLeft(2, '0');
    String offsetMinutes =
        (offset.inMinutes.remainder(60)).toString().padLeft(2, '0');
    String offsetString = "$sign$offsetHours:$offsetMinutes";
    return receivedDateTimeString + offsetString;
  }

  /// Transforma una hora en formato 24 horas a la hora local en formato 12 horas.
  ///
  /// ### Parámetros:
  /// - **`hour`**: Hora en formato 24 horas.
  ///
  /// ### Retorno:
  /// - Una cadena con la hora local en formato 12 horas (AM/PM).
  static String transformHourToLocalTime(String hour) {
    DateTime backendTime;
    if (hour.length > 5) {
      backendTime = DateFormat("HH:mm:ss").parse(hour);
    } else {
      backendTime = DateFormat("HH:mm").parse(hour);
    }
    Duration offset = DateTime.now().timeZoneOffset;
    DateTime localTime = backendTime.add(offset);
    return DateFormat("hh:mm a").format(localTime);
  }

  /// Ajusta una fecha y hora a la hora local en formato 12 horas.
  ///
  /// ### Parámetros:
  /// - **`dateString`**: Fecha y hora en formato `dd/MM/yyyy HH:mm`.
  ///
  /// ### Retorno:
  /// - Una cadena con la fecha ajustada en formato `dd/MM/yyyy hh:mm a`.
  static String adjustDateAndHourToLocalTime(String dateString) {
    DateFormat inputFormat = DateFormat('dd/MM/yyyy HH:mm');
    DateFormat outputFormat = DateFormat('dd/MM/yyyy hh:mm a');
    DateTime parsedDate = inputFormat.parse(dateString);
    Duration offset = DateTime.now().timeZoneOffset;
    DateTime adjustedDate = parsedDate.add(offset);
    return outputFormat.format(adjustedDate);
  }

// Cambia el formato de una fecha y hora de 24 horas a solo hora en formato 12 horas (AM/PM).
  ///
  /// ### Parámetros:
  /// - **`fechaHora`**: Fecha y hora en formato `dd/MM/yyyy HH:mm:ss`.
  ///
  /// ### Retorno:
  /// - Una cadena con la hora en formato 12 horas (AM/PM).
  static String changeFormatTime(String fechaHora) {
    try {
      final formatoEntrada = DateFormat('dd/MM/yyyy HH:mm:ss');
      final dateTime = formatoEntrada.parse(fechaHora);
      final formatoSalida = DateFormat('h:mm a');
      return formatoSalida.format(dateTime); // Ejemplo: "3:30 PM"
    } catch (e) {
      return 'Formato inválido';
    }
  }

  /// Obtiene solo la fecha de una cadena de fecha y hora.
  ///
  /// ### Parámetros:
  /// - **`fechaHora`**: Fecha y hora en formato `dd/MM/yyyy HH:mm:ss`.
  ///
  /// ### Retorno:
  /// - Una cadena con solo la fecha en formato `dd/MM/yyyy`.
  static String getDateOnly(String fechaHora) {
    try {
      final formatoEntrada = DateFormat('dd/MM/yyyy HH:mm:ss');
      final dateTime = formatoEntrada.parse(fechaHora);
      final formatoFecha = DateFormat('dd/MM/yyyy');
      return formatoFecha.format(dateTime); // Ejemplo: "19/05/2025"
    } catch (e) {
      return 'Formato inválido';
    }
  }

  /// Convierte una hora en formato de 24 horas a formato de 12 horas con AM/PM.
  ///
  /// ### Parámetros:
  /// - **`hora24`**: Hora en formato 24 horas.
  ///
  /// ### Retorno:
  /// - Una cadena con la hora en formato 12 horas (AM/PM).
  static String convertTimeTo12Hours(String hora24) {
    try {
      DateTime hora = DateFormat("HH:mm").parse(hora24);
      return DateFormat("hh:mm a").format(hora);
    } catch (e) {
      throw FormatException("Formato de hora inválido: $hora24");
    }
  }

  /// Convierte una fecha y hora de formato 24 horas a formato 12 horas con AM/PM.
  ///
  /// ### Parámetros:
  /// - **`fechaHora`**: Fecha y hora en formato `dd/MM/yyyy HH:mm:ss`.
  ///
  /// ### Retorno:
  /// - Una cadena con la fecha y hora en formato `dd/MM/yyyy h:mm a`.
  static String convertDateTimeTo12Hours(String fechaHora) {
    try {
      final formatoEntrada = DateFormat('dd/MM/yyyy HH:mm:ss');
      final dateTime = formatoEntrada.parse(fechaHora);
      final formatoSalida = DateFormat('dd/MM/yyyy h:mm a');
      return formatoSalida.format(dateTime); // Ejemplo: "21/05/2025 1:30 PM"
    } catch (e) {
      return 'Formato inválido';
    }
  }

  /// Transforma una fecha y hora a la hora local en formato 12 horas (AM/PM).
  ///
  /// ### Parámetros:
  /// - **`dateString`**: Fecha y hora en formato `dd/MM/yyyy HH:mm`.
  ///
  /// ### Retorno:
  /// - Una cadena con la hora ajustada en formato `hh:mm a`.
  static String transformDateAndHourToHourLocalTime(String dateString) {
    DateFormat inputFormat = DateFormat('dd/MM/yyyy HH:mm');
    DateFormat outputFormat = DateFormat('hh:mm a');
    DateTime parsedDate = inputFormat.parse(dateString);
    Duration offset = DateTime.now().timeZoneOffset;
    DateTime adjustedDate = parsedDate.add(offset);
    return outputFormat.format(adjustedDate);
  }

  /// Transforma una fecha y hora a la fecha local sin la hora.
  ///
  /// ### Parámetros:
  /// - **`dateString`**: Fecha y hora en formato `dd/MM/yyyy HH:mm:ss`.
  ///
  /// ### Retorno:
  /// - Un objeto `DateTime` con solo la fecha ajustada.
  static DateTime transformDateAndHourToDateLocalTime(String dateString) {
    DateFormat inputFormat = DateFormat('dd/MM/yyyy HH:mm:ss');
    DateTime parsedDate = inputFormat.parse(dateString);
    Duration removeHour = DateTime.now().timeZoneOffset;
    DateTime adjustedDate = parsedDate.add(removeHour);
    return DateTime(adjustedDate.year, adjustedDate.month, adjustedDate.day);
  }

  /// Formatea una fecha para mostrar el día de la semana y el mes.
  ///
  /// ### Parámetros:
  /// - **`dateString`**: Fecha en formato `yyyy-MM-dd HH:mm:ss` o `dd/MM/yyyy HH:mm:ss`.
  /// - **`deviceLanguage`**: Idioma del dispositivo (opcional, por defecto es inglés).
  ///
  /// ### Retorno:
  /// - Una cadena con la fecha formateada en el idioma especificado.
  static String formatDateInDay(String dateString, {String? deviceLanguage}) {
    DateTime date;
    if (dateString.contains('-')) {
      date = DateFormat("yyyy-MM-dd HH:mm:ss").parse(dateString);
    } else {
      date = DateFormat("dd/MM/yyyy HH:mm:ss").parse(dateString);
    }
    DateFormat dateFormat = DateFormat('EEEE d MMMM', deviceLanguage ?? 'en');
    return dateFormat.format(date);
  }

  /// Formatea una fecha para mostrar el día, mes y opcionalmente el año.
  ///
  /// ### Parámetros:
  /// - **`dateString`**: Fecha en formato `yyyy-MM-dd HH:mm:ss` o `dd/MM/yyyy HH:mm:ss`.
  /// - **`withYear`**: Indica si se debe incluir el año en el formato.
  /// - **`deviceLanguage`**: Idioma del dispositivo (opcional, por defecto es inglés).
  ///
  /// ### Retorno:
  /// - Una cadena con la fecha formateada en el idioma especificado.
  static String formatDateWithDayAndMonth(String dateString, bool withYear,
      {String? deviceLanguage}) {
    DateTime date;
    if (dateString.contains('-')) {
      date = DateFormat("yyyy-MM-dd HH:mm:ss").parse(dateString);
    } else {
      date = DateFormat("dd/MM/yyyy HH:mm:ss").parse(dateString);
    }
    DateFormat dateFormat = withYear
        ? DateFormat('d MMMM yyyy', deviceLanguage ?? 'en')
        : DateFormat('d MMMM', deviceLanguage ?? 'en');
    return dateFormat.format(date);
  }
}
