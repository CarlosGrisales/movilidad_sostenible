import 'package:appimotion_plus/models/drift/travel_database.dart';
import 'package:appimotion_plus/services/local_storage/travel_service.dart';
import 'package:drift/drift.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import '../../init_data.dart';
import 'travel_service_test.mocks.dart';

@GenerateMocks([
  TravelDatabase,
  $TravelsDriftTable,
  SimpleSelectStatement,
  InsertStatement
])
void main() {
  late MockTravelDatabase mockTravelDatabase;
  late Mock$TravelsDriftTable mockTravelsDriftTable;
  late MockSimpleSelectStatement<$TravelsDriftTable, TravelsDriftData>
      mockSimpleSelectStatement;
  late MockInsertStatement<$TravelsDriftTable, TravelsDriftData>
      mockInsertStatement;
  late TravelService travelService;

  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    iniDataTest();
  });

  setUp(() {
    mockTravelDatabase = MockTravelDatabase();
    mockTravelsDriftTable = Mock$TravelsDriftTable();
    mockSimpleSelectStatement =
        MockSimpleSelectStatement<$TravelsDriftTable, TravelsDriftData>();
    mockInsertStatement =
        MockInsertStatement<$TravelsDriftTable, TravelsDriftData>();
    travelService = TravelService(db: mockTravelDatabase);

    // Configura el getter travelsDrift
    when(mockTravelDatabase.travelsDrift).thenReturn(mockTravelsDriftTable);

    // Configura el getter options
    when(mockTravelDatabase.options).thenReturn(const DriftDatabaseOptions());

    // Configura el método into para devolver un InsertStatement simulado
    when(mockTravelDatabase.into(mockTravelsDriftTable))
        .thenReturn(mockInsertStatement);
  });

  tearDown(() {
    reset(mockTravelDatabase);
    reset(mockTravelsDriftTable);
    reset(mockSimpleSelectStatement);
    reset(mockInsertStatement);
  });

  test('should get last travel', () async {
    // Simula la operación de seleccionar el último registro
    final mockTravel = TravelsDriftData(
      id: 1,
      latitude: 30.0,
      longitude: 40.0,
      speed: 60.0,
    );

    // Configura el método select para devolver un SimpleSelectStatement simulado
    when(mockTravelDatabase.select(mockTravelsDriftTable))
        .thenReturn(mockSimpleSelectStatement);

    // Configura el método getSingle en el SimpleSelectStatement simulado
    when(mockSimpleSelectStatement.getSingle())
        .thenAnswer((_) async => mockTravel);

    // Llama al método
    final lastTravel = await travelService.getLastTravel();

    // Verifica que los datos sean correctos
    expect(lastTravel.latitude, 30.0);
    expect(lastTravel.longitude, 40.0);
    expect(lastTravel.speed, 60.0);
  });

  test('should get travel data', () async {
    // Simula la operación de seleccionar todos los registros
    final mockTravels = [
      const TravelsDriftData(
          id: 1, latitude: 10.0, longitude: 20.0, speed: 50.0),
      const TravelsDriftData(
          id: 2, latitude: 30.0, longitude: 40.0, speed: 60.0),
    ];

    // Configura el método select para devolver un SimpleSelectStatement simulado
    when(mockTravelDatabase.select(mockTravelsDriftTable))
        .thenReturn(mockSimpleSelectStatement);

    // Configura el método get en el SimpleSelectStatement simulado
    when(mockSimpleSelectStatement.get()).thenAnswer((_) async => mockTravels);

    // Llama al método
    final travels = await travelService.getTravelData();

    // Verifica que los datos sean correctos
    expect(travels, hasLength(2));
    expect(travels[0].latitude, 10.0);
    expect(travels[0].longitude, 20.0);
    expect(travels[0].speed, 50.0);
    expect(travels[1].latitude, 30.0);
    expect(travels[1].longitude, 40.0);
    expect(travels[1].speed, 60.0);
  });

  test('should insert travel', () async {
    // Simula la operación de insertar
    final mockInsertableTravel = TravelsDriftCompanion(
      latitude: Value(10.0),
      longitude: Value(20.0),
      speed: Value(50.0),
    );
    when(mockInsertStatement.insert(mockInsertableTravel))
        .thenAnswer((_) async => 1);

    // Llama al método
    await travelService.insertTravel(
        latitude: 10.0, longitude: 20.0, speed: 50.0);

    // Verifica que se haya llamado a la operación de insertar
    verify(mockInsertStatement.insert(mockInsertableTravel)).called(1);
  });
}
