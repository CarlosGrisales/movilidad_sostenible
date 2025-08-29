import 'package:appimotion_plus/models/manegement/final_register_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('FirstInformationModel', () {
    test('should create instance with given values', () {
      final model = FirstInformationModel(
        userId: 'u1',
        name: 'John',
        lastName: 'Doe',
        birthDate: '1990-01-01',
        prefix: '+1',
        phone: '123456789',
        genderId: 'g1',
      );

      expect(model.userId, 'u1');
      expect(model.name, 'John');
      expect(model.lastName, 'Doe');
      expect(model.birthDate, '1990-01-01');
      expect(model.prefix, '+1');
      expect(model.phone, '123456789');
      expect(model.genderId, 'g1');
    });
  });

  group('WorkInformationModel', () {
    test('should create instance with given values', () {
      final model = WorkInformationModel(
        direccion: '123 Main St',
        sedeId: 's1',
        zoneId: 'z1',
        dependenciaId: 'd1',
        worksDays: ['Monday', 'Tuesday'],
        estadoId: 'e1',
        ciudadId: 'c1',
        terminos: true,
        datosPersonles: false,
      );

      expect(model.direccion, '123 Main St');
      expect(model.sedeId, 's1');
      expect(model.zoneId, 'z1');
      expect(model.dependenciaId, 'd1');
      expect(model.worksDays, ['Monday', 'Tuesday']);
      expect(model.estadoId, 'e1');
      expect(model.ciudadId, 'c1');
      expect(model.terminos, true);
      expect(model.datosPersonles, false);
    });
  });

  group('VehicleInformationModel', () {
    test('should create instance with given values', () {
      final model = VehicleInformationModel(
        usualTranportationId: 't1',
      );

      expect(model.usualTranportationId, 't1');
    });
  });
}
