import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Inicializa los datos de prueba para el entorno de testing.
///
/// Esta función carga variables de entorno simuladas utilizando `dotenv.testLoad`
/// y establece valores iniciales simulados en `SharedPreferences` para pruebas unitarias.
/// Los datos incluyen información de usuario, tokens, configuración de zona,
/// idioma, y otros parámetros relevantes para el funcionamiento de la aplicación
/// en un entorno controlado de pruebas.
///
/// Útil para asegurar que los tests tengan un entorno consistente y predecible.
void iniDataTest([Map<String, dynamic>? mockData]) {
  dotenv.testLoad(fileInput: '''
    home=http://localhost:3000
    tenant=test-tenant
    clientId=test-client-id
    clientSecret=test-client-secret
    customAuthorizationUrl=http://localhost:3000/oauth/authorize
    redirectUri=http://localhost:3000/redirect
    GOOGLE_API_KEY_ANDROID=test-android-api-key
    GOOGLE_API_KEY_IOS=test-ios-api-key
    webAdminUrl=http://localhost:3000/
  ''');

  SharedPreferences.setMockInitialValues({
    'userDatav3': '{"id": "123", "name": "Test User"}',
    'codigo': 'ABC123',
    'userFullName': 'Test User',
    'userDependency': 'IT Department',
    'userEmail': 'test.user@example.com',
    'firebaseToken': 'mockedFirebaseToken123',
    'userGender': 'non-binary',
    'clientId': 'test-client-id',
    'token': 'mocked-token-123',
    'tokenEpm': 'mocked-epm-token-456',
    'countryCode': 'CO',
    'fixedCost': '1000',
    'showDialog': 'true',
    'lastLocation': '{"lat": 4.711, "lng": -74.0721}',
    'lastTimeLocation': DateTime.now().toIso8601String(),
    'zoneId': ['zone-01', 'zone-02', 'zone-03'],
    'zoneName': 'Test Zone',
    'userInZone': 'true',
    'language': 'es',
    'validateTripId': '1',
    'travelDatav3': '',
    'tripSharedId': '',
    'originLongitude': 0,
    'originLatitude': 0,
    'originAddress': '',
    'destinationLongitude': 0,
    'destinationLatitude': 0,
    'destinationAddress': '',
    'wayPointLongitude': '',
    'wayPointLatitude': '',
    'wayPointAddress': '',
    'transportType': '',
    'travelState': '',
    'travelType': '',
    'startTime': '',
    'routeId': '',
    'pathList': '',
    'driverName': '',
    'cellPhone': '',
    'googleDistance': '',
    'googleTime': '',
    'googleDestination': '',
    ...mockData ?? {},
  });
}
