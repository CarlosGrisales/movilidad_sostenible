// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'travel_database.dart';

// ignore_for_file: type=lint
class $TravelsDriftTable extends TravelsDrift
    with TableInfo<$TravelsDriftTable, TravelsDriftData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TravelsDriftTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _latitudeMeta =
      const VerificationMeta('latitude');
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
      'latitude', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _longitudeMeta =
      const VerificationMeta('longitude');
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
      'longitude', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _speedMeta = const VerificationMeta('speed');
  @override
  late final GeneratedColumn<double> speed = GeneratedColumn<double>(
      'speed', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, latitude, longitude, speed];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'travels_drift';
  @override
  VerificationContext validateIntegrity(Insertable<TravelsDriftData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('latitude')) {
      context.handle(_latitudeMeta,
          latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta));
    } else if (isInserting) {
      context.missing(_latitudeMeta);
    }
    if (data.containsKey('longitude')) {
      context.handle(_longitudeMeta,
          longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta));
    } else if (isInserting) {
      context.missing(_longitudeMeta);
    }
    if (data.containsKey('speed')) {
      context.handle(
          _speedMeta, speed.isAcceptableOrUnknown(data['speed']!, _speedMeta));
    } else if (isInserting) {
      context.missing(_speedMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TravelsDriftData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TravelsDriftData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      latitude: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}latitude'])!,
      longitude: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}longitude'])!,
      speed: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}speed'])!,
    );
  }

  @override
  $TravelsDriftTable createAlias(String alias) {
    return $TravelsDriftTable(attachedDatabase, alias);
  }
}

class TravelsDriftData extends DataClass
    implements Insertable<TravelsDriftData> {
  /// Identificador único para cada registro de viaje.
  final int id;

  /// Latitud del punto registrado durante el viaje.
  final double latitude;

  /// Longitud del punto registrado durante el viaje.
  final double longitude;

  /// Velocidad registrada en el punto del viaje.
  final double speed;
  const TravelsDriftData(
      {required this.id,
      required this.latitude,
      required this.longitude,
      required this.speed});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['latitude'] = Variable<double>(latitude);
    map['longitude'] = Variable<double>(longitude);
    map['speed'] = Variable<double>(speed);
    return map;
  }

  TravelsDriftCompanion toCompanion(bool nullToAbsent) {
    return TravelsDriftCompanion(
      id: Value(id),
      latitude: Value(latitude),
      longitude: Value(longitude),
      speed: Value(speed),
    );
  }

  factory TravelsDriftData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TravelsDriftData(
      id: serializer.fromJson<int>(json['id']),
      latitude: serializer.fromJson<double>(json['latitude']),
      longitude: serializer.fromJson<double>(json['longitude']),
      speed: serializer.fromJson<double>(json['speed']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'latitude': serializer.toJson<double>(latitude),
      'longitude': serializer.toJson<double>(longitude),
      'speed': serializer.toJson<double>(speed),
    };
  }

  TravelsDriftData copyWith(
          {int? id, double? latitude, double? longitude, double? speed}) =>
      TravelsDriftData(
        id: id ?? this.id,
        latitude: latitude ?? this.latitude,
        longitude: longitude ?? this.longitude,
        speed: speed ?? this.speed,
      );
  TravelsDriftData copyWithCompanion(TravelsDriftCompanion data) {
    return TravelsDriftData(
      id: data.id.present ? data.id.value : this.id,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      speed: data.speed.present ? data.speed.value : this.speed,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TravelsDriftData(')
          ..write('id: $id, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('speed: $speed')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, latitude, longitude, speed);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TravelsDriftData &&
          other.id == this.id &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.speed == this.speed);
}

class TravelsDriftCompanion extends UpdateCompanion<TravelsDriftData> {
  final Value<int> id;
  final Value<double> latitude;
  final Value<double> longitude;
  final Value<double> speed;
  const TravelsDriftCompanion({
    this.id = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.speed = const Value.absent(),
  });
  TravelsDriftCompanion.insert({
    this.id = const Value.absent(),
    required double latitude,
    required double longitude,
    required double speed,
  })  : latitude = Value(latitude),
        longitude = Value(longitude),
        speed = Value(speed);
  static Insertable<TravelsDriftData> custom({
    Expression<int>? id,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<double>? speed,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (speed != null) 'speed': speed,
    });
  }

  TravelsDriftCompanion copyWith(
      {Value<int>? id,
      Value<double>? latitude,
      Value<double>? longitude,
      Value<double>? speed}) {
    return TravelsDriftCompanion(
      id: id ?? this.id,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      speed: speed ?? this.speed,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (speed.present) {
      map['speed'] = Variable<double>(speed.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TravelsDriftCompanion(')
          ..write('id: $id, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('speed: $speed')
          ..write(')'))
        .toString();
  }
}

abstract class _$TravelDatabase extends GeneratedDatabase {
  _$TravelDatabase(QueryExecutor e) : super(e);
  $TravelDatabaseManager get managers => $TravelDatabaseManager(this);
  late final $TravelsDriftTable travelsDrift = $TravelsDriftTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [travelsDrift];
}

typedef $$TravelsDriftTableCreateCompanionBuilder = TravelsDriftCompanion
    Function({
  Value<int> id,
  required double latitude,
  required double longitude,
  required double speed,
});
typedef $$TravelsDriftTableUpdateCompanionBuilder = TravelsDriftCompanion
    Function({
  Value<int> id,
  Value<double> latitude,
  Value<double> longitude,
  Value<double> speed,
});

class $$TravelsDriftTableFilterComposer
    extends Composer<_$TravelDatabase, $TravelsDriftTable> {
  $$TravelsDriftTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get latitude => $composableBuilder(
      column: $table.latitude, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get longitude => $composableBuilder(
      column: $table.longitude, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get speed => $composableBuilder(
      column: $table.speed, builder: (column) => ColumnFilters(column));
}

class $$TravelsDriftTableOrderingComposer
    extends Composer<_$TravelDatabase, $TravelsDriftTable> {
  $$TravelsDriftTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get latitude => $composableBuilder(
      column: $table.latitude, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get longitude => $composableBuilder(
      column: $table.longitude, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get speed => $composableBuilder(
      column: $table.speed, builder: (column) => ColumnOrderings(column));
}

class $$TravelsDriftTableAnnotationComposer
    extends Composer<_$TravelDatabase, $TravelsDriftTable> {
  $$TravelsDriftTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<double> get speed =>
      $composableBuilder(column: $table.speed, builder: (column) => column);
}

class $$TravelsDriftTableTableManager extends RootTableManager<
    _$TravelDatabase,
    $TravelsDriftTable,
    TravelsDriftData,
    $$TravelsDriftTableFilterComposer,
    $$TravelsDriftTableOrderingComposer,
    $$TravelsDriftTableAnnotationComposer,
    $$TravelsDriftTableCreateCompanionBuilder,
    $$TravelsDriftTableUpdateCompanionBuilder,
    (
      TravelsDriftData,
      BaseReferences<_$TravelDatabase, $TravelsDriftTable, TravelsDriftData>
    ),
    TravelsDriftData,
    PrefetchHooks Function()> {
  $$TravelsDriftTableTableManager(_$TravelDatabase db, $TravelsDriftTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TravelsDriftTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TravelsDriftTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TravelsDriftTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<double> latitude = const Value.absent(),
            Value<double> longitude = const Value.absent(),
            Value<double> speed = const Value.absent(),
          }) =>
              TravelsDriftCompanion(
            id: id,
            latitude: latitude,
            longitude: longitude,
            speed: speed,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required double latitude,
            required double longitude,
            required double speed,
          }) =>
              TravelsDriftCompanion.insert(
            id: id,
            latitude: latitude,
            longitude: longitude,
            speed: speed,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$TravelsDriftTableProcessedTableManager = ProcessedTableManager<
    _$TravelDatabase,
    $TravelsDriftTable,
    TravelsDriftData,
    $$TravelsDriftTableFilterComposer,
    $$TravelsDriftTableOrderingComposer,
    $$TravelsDriftTableAnnotationComposer,
    $$TravelsDriftTableCreateCompanionBuilder,
    $$TravelsDriftTableUpdateCompanionBuilder,
    (
      TravelsDriftData,
      BaseReferences<_$TravelDatabase, $TravelsDriftTable, TravelsDriftData>
    ),
    TravelsDriftData,
    PrefetchHooks Function()>;

class $TravelDatabaseManager {
  final _$TravelDatabase _db;
  $TravelDatabaseManager(this._db);
  $$TravelsDriftTableTableManager get travelsDrift =>
      $$TravelsDriftTableTableManager(_db, _db.travelsDrift);
}
