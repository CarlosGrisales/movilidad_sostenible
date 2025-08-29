import 'package:appimotion_plus/utils/helpers/hours_centralizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('en', '');
  });
  group('HoursCentralization Tests', () {
    test('ajustarFecha should adjust date to local timezone', () {
      const fecha = "2023-10-01T12:00:00Z";
      final result = HoursCentralization.ajustarFecha(fecha);
      expect(result, isNotNull);
      expect(result.contains('T'), isTrue);
    });

    test('convertirAUTC should convert date to UTC format', () {
      const fecha = "2023-10-01T12:00:00";
      final result = HoursCentralization.convertirAUTC(fecha);
      expect(result, '2023-10-01T17:00:00.000');
    });

    test('ajustarFechaLocal should adjust date to local timezone', () {
      const fecha = "2023-10-01T12:00:00Z";
      final result = HoursCentralization.ajustarFechaLocal(fecha);
      expect(result, isNotNull);
      expect(result.contains('T'), isTrue);
    });

    test('getCurrentUtcNow should return current UTC time', () {
      final result = HoursCentralization.getCurrentUtcNow();
      expect(result, isNotNull);
      expect(result.contains('T'), isTrue);
    });

    test('adjustDateFromNow should adjust current date by minutes', () {
      const minutos = 30;
      final result = HoursCentralization.adjustDateFromNow(minutos);
      expect(result, isNotNull);
      expect(result.contains('T'), isTrue);
    });

    test('addOffset should add local timezone offset to date', () {
      const fecha = "2023-10-01T12:00:00";
      final result = HoursCentralization.addOffset(fecha);
      expect(result, isNotNull);
      expect(result.contains('+') || result.contains('-'), isTrue);
    });

    test(
        'transformHourToLocalTime should convert 24-hour time to 12-hour format',
        () {
      const hour = "14:30:00";
      final result = HoursCentralization.transformHourToLocalTime(hour);
      expect(result, "09:30 AM");
    });

    test(
        'adjustDateAndHourToLocalTime should adjust date and time to local timezone',
        () {
      const dateString = "01/10/2023 14:30";
      final result =
          HoursCentralization.adjustDateAndHourToLocalTime(dateString);
      expect(result, isNotNull);
      expect(result.contains('PM') || result.contains('AM'), isTrue);
    });

    test('changeFormatTime should change time format to 12-hour format', () {
      const fechaHora = "01/10/2023 14:30:00";
      final result = HoursCentralization.changeFormatTime(fechaHora);
      expect(result, "2:30 PM");
    });

    test('getDateOnly should return only the date from a datetime string', () {
      const fechaHora = "01/10/2023 14:30:00";
      final result = HoursCentralization.getDateOnly(fechaHora);
      expect(result, "01/10/2023");
    });

    test('convertTimeTo12Hours should convert 24-hour time to 12-hour format',
        () {
      const hora24 = "14:30";
      final result = HoursCentralization.convertTimeTo12Hours(hora24);
      expect(result, "02:30 PM");
    });

    test('convertDateTimeTo12Hours should convert datetime to 12-hour format',
        () {
      const fechaHora = "01/10/2023 14:30:00";
      final result = HoursCentralization.convertDateTimeTo12Hours(fechaHora);
      expect(result, "01/10/2023 2:30 PM");
    });

    test(
        'transformDateAndHourToHourLocalTime should adjust time to local timezone',
        () {
      const dateString = "01/10/2023 14:30";
      final result =
          HoursCentralization.transformDateAndHourToHourLocalTime(dateString);
      expect(result, isNotNull);
      expect(result.contains('PM') || result.contains('AM'), isTrue);
    });

    test(
        'transformDateAndHourToDateLocalTime should adjust date to local timezone',
        () {
      const dateString = "01/10/2023 14:30:00";
      final result =
          HoursCentralization.transformDateAndHourToDateLocalTime(dateString);
      expect(result, isA<DateTime>());
      expect(result.year, 2023);
      expect(result.month, 10);
      expect(result.day, 1);
    });

    test('formatDateInDay should format date to show day and month', () {
      const dateString = "2023-10-01 14:30:00";
      final result = HoursCentralization.formatDateInDay(
        dateString,
        deviceLanguage: 'en',
      );
      expect(result, isNotNull);
      expect(result.contains('October'), isTrue);
    });

    test('formatDateWithDayAndMonth should format date with day and month', () {
      const dateString = "2023-10-01 14:30:00";
      final result = HoursCentralization.formatDateWithDayAndMonth(
          dateString, true,
          deviceLanguage: 'en');
      expect(result, isNotNull);
      expect(result.contains('October'), isTrue);
      expect(result.contains('2023'), isTrue);
    });
  });
}
