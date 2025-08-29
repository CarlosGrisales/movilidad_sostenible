import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:appimotion_plus/controllers/preferences/user_data_prefs.dart';
import 'package:appimotion_plus/models/identity/user.dart';

void main() {
  late ProviderContainer container;
  late UserDataPrefs userDataPrefs;

  setUp(() {
    // Configura un mock de SharedPreferences
    SharedPreferences.setMockInitialValues({});
    // Inicializa el contenedor de Riverpod
    container = ProviderContainer();
    // Obtén la instancia de UserDataPrefs desde el proveedor
    userDataPrefs = container.read(userDataPrefsProvider);
  });

  tearDown(() {
    // Limpia el contenedor después de cada test
    container.dispose();
  });
  group('UserDataPrefs', () {
    test('should save and retrieve user token', () async {
      const token = 'mocked_token';

      // Guarda el token
      await userDataPrefs.setUserData(UserAppimotion(token: token));

      // Recupera el token
      final result = await userDataPrefs.getUserToken();

      // Verifica que el token sea el esperado
      expect(result, token);
    });

    test('should save and retrieve user full name', () async {
      const fullName = 'John Doe';

      // Guarda el nombre completo
      await userDataPrefs.setUserFullName(fullName);

      // Recupera el nombre completo
      final result = await userDataPrefs.getUserFullName();

      // Verifica que el nombre sea el esperado
      expect(result, fullName);
    });

    test('should save and retrieve user code', () async {
      const code = '12345';

      // Guarda el código del usuario
      await userDataPrefs.setCodeData(UserAppimotion(codigo: code));

      // Recupera el código del usuario
      final result = await userDataPrefs.getUserCode();

      // Verifica que el código sea el esperado
      expect(result, code);
    });

    test('should save and retrieve Firebase token', () async {
      const firebaseToken = 'firebase_mocked_token';

      // Guarda el token de Firebase
      await userDataPrefs.setFirebaseToken(firebaseToken);

      // Recupera el token de Firebase
      final result = await userDataPrefs.getFirebaseToken();

      // Verifica que el token sea el esperado
      expect(result, firebaseToken);
    });

    test('should save and retrieve user dependency', () async {
      const dependency = 'IT Department';

      // Guarda la dependencia del usuario
      await userDataPrefs.setUserDependency(dependency);

      // Recupera la dependencia del usuario
      final result = await userDataPrefs.getUserDependency();

      // Verifica que la dependencia sea la esperada
      expect(result, dependency);
    });

    test('should save and retrieve show dialog preference', () async {
      const showDialog = true;

      // Guarda la preferencia de mostrar el diálogo
      await userDataPrefs.setUserShowDialog(showDialog);

      // Recupera la preferencia de mostrar el diálogo
      final result = await userDataPrefs.getUserShowDialog();

      // Verifica que la preferencia sea la esperada
      expect(result, showDialog);
    });

    test('should save and retrieve language', () async {
      const language = 'en';

      // Guarda el idioma
      await userDataPrefs.setLanguage(language);

      // Recupera el idioma
      final result = await userDataPrefs.getLanguage();

      // Verifica que el idioma sea el esperado
      expect(result, language);
    });

    test('should save and retrieve last location', () async {
      const location = 'New York';

      // Guarda la última ubicación
      await userDataPrefs.setLastLocation(location);

      // Recupera la última ubicación
      final result = await userDataPrefs.getLastLocation();

      // Verifica que la ubicación sea la esperada
      expect(result, location);
    });

    test('should save and retrieve last time location', () async {
      const time = '2023-01-01 12:00:00';

      // Guarda la última hora de ubicación
      await userDataPrefs.setLastTimeLocation(time);

      // Recupera la última hora de ubicación
      final result = await userDataPrefs.getLastTimeLocation();

      // Verifica que la hora sea la esperada
      expect(result, time);
    });

    test('should save and retrieve zone ID', () async {
      const zoneId = ['zone1', 'zone2'];

      // Guarda los IDs de zona
      await userDataPrefs.setZoneId(zoneId);

      // Recupera los IDs de zona
      final result = await userDataPrefs.getZoneId();

      // Verifica que los IDs sean los esperados
      expect(result, zoneId);
    });

    test('should save and retrieve zone name', () async {
      const zoneName = ['Zone A', 'Zone B'];

      // Guarda los nombres de zona
      await userDataPrefs.setZoneName(zoneName);

      // Recupera los nombres de zona
      final result = await userDataPrefs.getZoneName();

      // Verifica que los nombres sean los esperados
      expect(result, zoneName);
    });

    test('should save and retrieve user in zone status', () async {
      const isInZone = true;

      // Guarda el estado de usuario en zona
      await userDataPrefs.isUserInZone(isInZone);

      // Recupera el estado de usuario en zona
      final result = await userDataPrefs.getIsUserInZone();

      // Verifica que el estado sea el esperado
      expect(result, isInZone);
    });

    test('should delete user token', () async {
      const token = 'mocked_token';

      // Guarda el token
      await userDataPrefs.setUserData(UserAppimotion(token: token));

      // Elimina el token
      await userDataPrefs.deleteUserToken();

      // Verifica que el token haya sido eliminado
      final result = await userDataPrefs.getUserToken();
      expect(result, 'NO HAY TOKEN');
    });

    test('should delete zone ID', () async {
      const zoneId = ['zone1', 'zone2'];

      // Guarda los IDs de zona
      await userDataPrefs.setZoneId(zoneId);

      // Elimina los IDs de zona
      await userDataPrefs.deleteZoneId();

      // Verifica que los IDs hayan sido eliminados
      final result = await userDataPrefs.getZoneId();
      expect(result, []);
    });

    // Nuevas pruebas para las líneas sin cobertura
    test('should save and retrieve client ID', () async {
      const clientId = 'mocked_client_id';

      // Guarda el client ID
      await userDataPrefs.setClientId(clientId);

      // Recupera el client ID
      final result = await userDataPrefs.getClientId();

      // Verifica que el client ID sea el esperado
      expect(result, clientId);
    });

    test('should retrieve default EPM token if not set', () async {
      // Recupera el token de EPM sin haberlo configurado
      final result = await userDataPrefs.getEpmToken();

      // Verifica que el valor predeterminado sea el esperado
      expect(result, 'NO HAY TOKEN DE EPM');
    });

    test('should delete EPM token', () async {
      const epmToken = 'mocked_epm_token';

      // Guarda el token de EPM
      await userDataPrefs.setUserData(UserAppimotion(token: epmToken));

      // Elimina el token de EPM
      await userDataPrefs.deleteEpmToken();

      // Verifica que el token haya sido eliminado
      final result = await userDataPrefs.getEpmToken();
      expect(result, 'NO HAY TOKEN DE EPM');
    });

    test('should delete zone name', () async {
      const zoneName = ['Zone A', 'Zone B'];

      // Guarda los nombres de zona
      await userDataPrefs.setZoneName(zoneName);

      // Elimina los nombres de zona
      await userDataPrefs.deleteZoneName();

      // Verifica que los nombres hayan sido eliminados
      final result = await userDataPrefs.getZoneName();
      expect(result, []);
    });
  });
}
