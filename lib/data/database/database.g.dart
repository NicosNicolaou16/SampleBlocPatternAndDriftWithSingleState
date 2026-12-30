// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $GalaxiesTable extends Galaxies
    with TableInfo<$GalaxiesTable, GalaxiesEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GalaxiesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _galaxyTypeMeta =
      const VerificationMeta('galaxyType');
  @override
  late final GeneratedColumn<String> galaxyType = GeneratedColumn<String>(
      'galaxy_type', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _imageMeta = const VerificationMeta('image');
  @override
  late final GeneratedColumn<String> image = GeneratedColumn<String>(
      'image', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [id, name, galaxyType, image];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'galaxies';
  @override
  VerificationContext validateIntegrity(Insertable<GalaxiesEntity> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    }
    if (data.containsKey('galaxy_type')) {
      context.handle(
          _galaxyTypeMeta,
          galaxyType.isAcceptableOrUnknown(
              data['galaxy_type']!, _galaxyTypeMeta));
    }
    if (data.containsKey('image')) {
      context.handle(
          _imageMeta, image.isAcceptableOrUnknown(data['image']!, _imageMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GalaxiesEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GalaxiesEntity(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name']),
      galaxyType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}galaxy_type']),
      image: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}image']),
    );
  }

  @override
  $GalaxiesTable createAlias(String alias) {
    return $GalaxiesTable(attachedDatabase, alias);
  }
}

class GalaxiesCompanion extends UpdateCompanion<GalaxiesEntity> {
  final Value<int> id;
  final Value<String?> name;
  final Value<String?> galaxyType;
  final Value<String?> image;
  const GalaxiesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.galaxyType = const Value.absent(),
    this.image = const Value.absent(),
  });
  GalaxiesCompanion.insert({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.galaxyType = const Value.absent(),
    this.image = const Value.absent(),
  });
  static Insertable<GalaxiesEntity> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? galaxyType,
    Expression<String>? image,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (galaxyType != null) 'galaxy_type': galaxyType,
      if (image != null) 'image': image,
    });
  }

  GalaxiesCompanion copyWith(
      {Value<int>? id,
      Value<String?>? name,
      Value<String?>? galaxyType,
      Value<String?>? image}) {
    return GalaxiesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      galaxyType: galaxyType ?? this.galaxyType,
      image: image ?? this.image,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (galaxyType.present) {
      map['galaxy_type'] = Variable<String>(galaxyType.value);
    }
    if (image.present) {
      map['image'] = Variable<String>(image.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GalaxiesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('galaxyType: $galaxyType, ')
          ..write('image: $image')
          ..write(')'))
        .toString();
  }
}

class $BlackHoleTable extends BlackHole
    with TableInfo<$BlackHoleTable, BlackHoleEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BlackHoleTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _massSolarMeta =
      const VerificationMeta('massSolar');
  @override
  late final GeneratedColumn<double> massSolar = GeneratedColumn<double>(
      'mass_solar', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _imageMeta = const VerificationMeta('image');
  @override
  late final GeneratedColumn<String> image = GeneratedColumn<String>(
      'image', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _galaxyIdMeta =
      const VerificationMeta('galaxyId');
  @override
  late final GeneratedColumn<int> galaxyId = GeneratedColumn<int>(
      'galaxy_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'UNIQUE REFERENCES galaxies (id)'));
  @override
  List<GeneratedColumn> get $columns => [id, name, massSolar, image, galaxyId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'black_hole';
  @override
  VerificationContext validateIntegrity(Insertable<BlackHoleEntity> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    }
    if (data.containsKey('mass_solar')) {
      context.handle(_massSolarMeta,
          massSolar.isAcceptableOrUnknown(data['mass_solar']!, _massSolarMeta));
    }
    if (data.containsKey('image')) {
      context.handle(
          _imageMeta, image.isAcceptableOrUnknown(data['image']!, _imageMeta));
    }
    if (data.containsKey('galaxy_id')) {
      context.handle(_galaxyIdMeta,
          galaxyId.isAcceptableOrUnknown(data['galaxy_id']!, _galaxyIdMeta));
    } else if (isInserting) {
      context.missing(_galaxyIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BlackHoleEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BlackHoleEntity(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name']),
      massSolar: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}mass_solar']),
      image: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}image']),
      galaxyId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}galaxy_id'])!,
    );
  }

  @override
  $BlackHoleTable createAlias(String alias) {
    return $BlackHoleTable(attachedDatabase, alias);
  }
}

class BlackHoleCompanion extends UpdateCompanion<BlackHoleEntity> {
  final Value<int> id;
  final Value<String?> name;
  final Value<double?> massSolar;
  final Value<String?> image;
  final Value<int> galaxyId;
  const BlackHoleCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.massSolar = const Value.absent(),
    this.image = const Value.absent(),
    this.galaxyId = const Value.absent(),
  });
  BlackHoleCompanion.insert({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.massSolar = const Value.absent(),
    this.image = const Value.absent(),
    required int galaxyId,
  }) : galaxyId = Value(galaxyId);
  static Insertable<BlackHoleEntity> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<double>? massSolar,
    Expression<String>? image,
    Expression<int>? galaxyId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (massSolar != null) 'mass_solar': massSolar,
      if (image != null) 'image': image,
      if (galaxyId != null) 'galaxy_id': galaxyId,
    });
  }

  BlackHoleCompanion copyWith(
      {Value<int>? id,
      Value<String?>? name,
      Value<double?>? massSolar,
      Value<String?>? image,
      Value<int>? galaxyId}) {
    return BlackHoleCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      massSolar: massSolar ?? this.massSolar,
      image: image ?? this.image,
      galaxyId: galaxyId ?? this.galaxyId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (massSolar.present) {
      map['mass_solar'] = Variable<double>(massSolar.value);
    }
    if (image.present) {
      map['image'] = Variable<String>(image.value);
    }
    if (galaxyId.present) {
      map['galaxy_id'] = Variable<int>(galaxyId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BlackHoleCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('massSolar: $massSolar, ')
          ..write('image: $image, ')
          ..write('galaxyId: $galaxyId')
          ..write(')'))
        .toString();
  }
}

class $PlanetsTable extends Planets
    with TableInfo<$PlanetsTable, PlanetsEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlanetsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _moonsMeta = const VerificationMeta('moons');
  @override
  late final GeneratedColumn<int> moons = GeneratedColumn<int>(
      'moons', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _imageMeta = const VerificationMeta('image');
  @override
  late final GeneratedColumn<String> image = GeneratedColumn<String>(
      'image', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _galaxyIdMeta =
      const VerificationMeta('galaxyId');
  @override
  late final GeneratedColumn<int> galaxyId = GeneratedColumn<int>(
      'galaxy_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES galaxies (id)'));
  @override
  List<GeneratedColumn> get $columns => [id, name, moons, image, galaxyId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'planets';
  @override
  VerificationContext validateIntegrity(Insertable<PlanetsEntity> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    }
    if (data.containsKey('moons')) {
      context.handle(
          _moonsMeta, moons.isAcceptableOrUnknown(data['moons']!, _moonsMeta));
    }
    if (data.containsKey('image')) {
      context.handle(
          _imageMeta, image.isAcceptableOrUnknown(data['image']!, _imageMeta));
    }
    if (data.containsKey('galaxy_id')) {
      context.handle(_galaxyIdMeta,
          galaxyId.isAcceptableOrUnknown(data['galaxy_id']!, _galaxyIdMeta));
    } else if (isInserting) {
      context.missing(_galaxyIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PlanetsEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlanetsEntity(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name']),
      moons: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}moons']),
      image: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}image']),
      galaxyId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}galaxy_id'])!,
    );
  }

  @override
  $PlanetsTable createAlias(String alias) {
    return $PlanetsTable(attachedDatabase, alias);
  }
}

class PlanetsCompanion extends UpdateCompanion<PlanetsEntity> {
  final Value<int> id;
  final Value<String?> name;
  final Value<int?> moons;
  final Value<String?> image;
  final Value<int> galaxyId;
  const PlanetsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.moons = const Value.absent(),
    this.image = const Value.absent(),
    this.galaxyId = const Value.absent(),
  });
  PlanetsCompanion.insert({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.moons = const Value.absent(),
    this.image = const Value.absent(),
    required int galaxyId,
  }) : galaxyId = Value(galaxyId);
  static Insertable<PlanetsEntity> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? moons,
    Expression<String>? image,
    Expression<int>? galaxyId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (moons != null) 'moons': moons,
      if (image != null) 'image': image,
      if (galaxyId != null) 'galaxy_id': galaxyId,
    });
  }

  PlanetsCompanion copyWith(
      {Value<int>? id,
      Value<String?>? name,
      Value<int?>? moons,
      Value<String?>? image,
      Value<int>? galaxyId}) {
    return PlanetsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      moons: moons ?? this.moons,
      image: image ?? this.image,
      galaxyId: galaxyId ?? this.galaxyId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (moons.present) {
      map['moons'] = Variable<int>(moons.value);
    }
    if (image.present) {
      map['image'] = Variable<String>(image.value);
    }
    if (galaxyId.present) {
      map['galaxy_id'] = Variable<int>(galaxyId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlanetsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('moons: $moons, ')
          ..write('image: $image, ')
          ..write('galaxyId: $galaxyId')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDb extends GeneratedDatabase {
  _$AppDb(QueryExecutor e) : super(e);
  $AppDbManager get managers => $AppDbManager(this);
  late final $GalaxiesTable galaxies = $GalaxiesTable(this);
  late final $BlackHoleTable blackHole = $BlackHoleTable(this);
  late final $PlanetsTable planets = $PlanetsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [galaxies, blackHole, planets];
}

typedef $$GalaxiesTableCreateCompanionBuilder = GalaxiesCompanion Function({
  Value<int> id,
  Value<String?> name,
  Value<String?> galaxyType,
  Value<String?> image,
});
typedef $$GalaxiesTableUpdateCompanionBuilder = GalaxiesCompanion Function({
  Value<int> id,
  Value<String?> name,
  Value<String?> galaxyType,
  Value<String?> image,
});

final class $$GalaxiesTableReferences
    extends BaseReferences<_$AppDb, $GalaxiesTable, GalaxiesEntity> {
  $$GalaxiesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$BlackHoleTable, List<BlackHoleEntity>>
      _blackHoleRefsTable(_$AppDb db) =>
          MultiTypedResultKey.fromTable(db.blackHole,
              aliasName: 'galaxies__id__black_hole__galaxy_id');

  $$BlackHoleTableProcessedTableManager get blackHoleRefs {
    final manager = $$BlackHoleTableTableManager($_db, $_db.blackHole)
        .filter((f) => f.galaxyId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_blackHoleRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$PlanetsTable, List<PlanetsEntity>>
      _planetsRefsTable(_$AppDb db) => MultiTypedResultKey.fromTable(db.planets,
          aliasName: 'galaxies__id__planets__galaxy_id');

  $$PlanetsTableProcessedTableManager get planetsRefs {
    final manager = $$PlanetsTableTableManager($_db, $_db.planets)
        .filter((f) => f.galaxyId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_planetsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$GalaxiesTableFilterComposer extends Composer<_$AppDb, $GalaxiesTable> {
  $$GalaxiesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get galaxyType => $composableBuilder(
      column: $table.galaxyType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get image => $composableBuilder(
      column: $table.image, builder: (column) => ColumnFilters(column));

  Expression<bool> blackHoleRefs(
      Expression<bool> Function($$BlackHoleTableFilterComposer f) f) {
    final $$BlackHoleTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.blackHole,
        getReferencedColumn: (t) => t.galaxyId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$BlackHoleTableFilterComposer(
              $db: $db,
              $table: $db.blackHole,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> planetsRefs(
      Expression<bool> Function($$PlanetsTableFilterComposer f) f) {
    final $$PlanetsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.planets,
        getReferencedColumn: (t) => t.galaxyId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PlanetsTableFilterComposer(
              $db: $db,
              $table: $db.planets,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$GalaxiesTableOrderingComposer
    extends Composer<_$AppDb, $GalaxiesTable> {
  $$GalaxiesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get galaxyType => $composableBuilder(
      column: $table.galaxyType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get image => $composableBuilder(
      column: $table.image, builder: (column) => ColumnOrderings(column));
}

class $$GalaxiesTableAnnotationComposer
    extends Composer<_$AppDb, $GalaxiesTable> {
  $$GalaxiesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get galaxyType => $composableBuilder(
      column: $table.galaxyType, builder: (column) => column);

  GeneratedColumn<String> get image =>
      $composableBuilder(column: $table.image, builder: (column) => column);

  Expression<T> blackHoleRefs<T extends Object>(
      Expression<T> Function($$BlackHoleTableAnnotationComposer a) f) {
    final $$BlackHoleTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.blackHole,
        getReferencedColumn: (t) => t.galaxyId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$BlackHoleTableAnnotationComposer(
              $db: $db,
              $table: $db.blackHole,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> planetsRefs<T extends Object>(
      Expression<T> Function($$PlanetsTableAnnotationComposer a) f) {
    final $$PlanetsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.planets,
        getReferencedColumn: (t) => t.galaxyId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PlanetsTableAnnotationComposer(
              $db: $db,
              $table: $db.planets,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$GalaxiesTableTableManager extends RootTableManager<
    _$AppDb,
    $GalaxiesTable,
    GalaxiesEntity,
    $$GalaxiesTableFilterComposer,
    $$GalaxiesTableOrderingComposer,
    $$GalaxiesTableAnnotationComposer,
    $$GalaxiesTableCreateCompanionBuilder,
    $$GalaxiesTableUpdateCompanionBuilder,
    (GalaxiesEntity, $$GalaxiesTableReferences),
    GalaxiesEntity,
    PrefetchHooks Function({bool blackHoleRefs, bool planetsRefs})> {
  $$GalaxiesTableTableManager(_$AppDb db, $GalaxiesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GalaxiesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GalaxiesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GalaxiesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String?> name = const Value.absent(),
            Value<String?> galaxyType = const Value.absent(),
            Value<String?> image = const Value.absent(),
          }) =>
              GalaxiesCompanion(
            id: id,
            name: name,
            galaxyType: galaxyType,
            image: image,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String?> name = const Value.absent(),
            Value<String?> galaxyType = const Value.absent(),
            Value<String?> image = const Value.absent(),
          }) =>
              GalaxiesCompanion.insert(
            id: id,
            name: name,
            galaxyType: galaxyType,
            image: image,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$GalaxiesTable, GalaxiesEntity>(table),
                    $$GalaxiesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {blackHoleRefs = false, planetsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (blackHoleRefs) db.blackHole,
                if (planetsRefs) db.planets
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (blackHoleRefs)
                    await $_getPrefetchedDataByColumns<GalaxiesEntity,
                            $GalaxiesTable, BlackHoleEntity, $BlackHoleTable>(
                        currentTable: table,
                        referencedTable:
                            $$GalaxiesTableReferences._blackHoleRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$GalaxiesTableReferences(db, table, p0)
                                .blackHoleRefs,
                        currentColumn: 'id',
                        referencedColumn: 'galaxy_id',
                        typedResults: items),
                  if (planetsRefs)
                    await $_getPrefetchedDataByColumns<GalaxiesEntity,
                            $GalaxiesTable, PlanetsEntity, $PlanetsTable>(
                        currentTable: table,
                        referencedTable:
                            $$GalaxiesTableReferences._planetsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$GalaxiesTableReferences(db, table, p0)
                                .planetsRefs,
                        currentColumn: 'id',
                        referencedColumn: 'galaxy_id',
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$GalaxiesTableProcessedTableManager = ProcessedTableManager<
    _$AppDb,
    $GalaxiesTable,
    GalaxiesEntity,
    $$GalaxiesTableFilterComposer,
    $$GalaxiesTableOrderingComposer,
    $$GalaxiesTableAnnotationComposer,
    $$GalaxiesTableCreateCompanionBuilder,
    $$GalaxiesTableUpdateCompanionBuilder,
    (GalaxiesEntity, $$GalaxiesTableReferences),
    GalaxiesEntity,
    PrefetchHooks Function({bool blackHoleRefs, bool planetsRefs})>;
typedef $$BlackHoleTableCreateCompanionBuilder = BlackHoleCompanion Function({
  Value<int> id,
  Value<String?> name,
  Value<double?> massSolar,
  Value<String?> image,
  required int galaxyId,
});
typedef $$BlackHoleTableUpdateCompanionBuilder = BlackHoleCompanion Function({
  Value<int> id,
  Value<String?> name,
  Value<double?> massSolar,
  Value<String?> image,
  Value<int> galaxyId,
});

final class $$BlackHoleTableReferences
    extends BaseReferences<_$AppDb, $BlackHoleTable, BlackHoleEntity> {
  $$BlackHoleTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $GalaxiesTable _galaxyIdTable(_$AppDb db) =>
      db.galaxies.createAlias('black_hole__galaxy_id__galaxies__id');

  $$GalaxiesTableProcessedTableManager get galaxyId {
    final $_column = $_itemColumn<int>('galaxy_id')!;

    final manager = $$GalaxiesTableTableManager($_db, $_db.galaxies)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_galaxyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$BlackHoleTableFilterComposer
    extends Composer<_$AppDb, $BlackHoleTable> {
  $$BlackHoleTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get massSolar => $composableBuilder(
      column: $table.massSolar, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get image => $composableBuilder(
      column: $table.image, builder: (column) => ColumnFilters(column));

  $$GalaxiesTableFilterComposer get galaxyId {
    final $$GalaxiesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.galaxyId,
        referencedTable: $db.galaxies,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$GalaxiesTableFilterComposer(
              $db: $db,
              $table: $db.galaxies,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$BlackHoleTableOrderingComposer
    extends Composer<_$AppDb, $BlackHoleTable> {
  $$BlackHoleTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get massSolar => $composableBuilder(
      column: $table.massSolar, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get image => $composableBuilder(
      column: $table.image, builder: (column) => ColumnOrderings(column));

  $$GalaxiesTableOrderingComposer get galaxyId {
    final $$GalaxiesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.galaxyId,
        referencedTable: $db.galaxies,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$GalaxiesTableOrderingComposer(
              $db: $db,
              $table: $db.galaxies,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$BlackHoleTableAnnotationComposer
    extends Composer<_$AppDb, $BlackHoleTable> {
  $$BlackHoleTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get massSolar =>
      $composableBuilder(column: $table.massSolar, builder: (column) => column);

  GeneratedColumn<String> get image =>
      $composableBuilder(column: $table.image, builder: (column) => column);

  $$GalaxiesTableAnnotationComposer get galaxyId {
    final $$GalaxiesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.galaxyId,
        referencedTable: $db.galaxies,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$GalaxiesTableAnnotationComposer(
              $db: $db,
              $table: $db.galaxies,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$BlackHoleTableTableManager extends RootTableManager<
    _$AppDb,
    $BlackHoleTable,
    BlackHoleEntity,
    $$BlackHoleTableFilterComposer,
    $$BlackHoleTableOrderingComposer,
    $$BlackHoleTableAnnotationComposer,
    $$BlackHoleTableCreateCompanionBuilder,
    $$BlackHoleTableUpdateCompanionBuilder,
    (BlackHoleEntity, $$BlackHoleTableReferences),
    BlackHoleEntity,
    PrefetchHooks Function({bool galaxyId})> {
  $$BlackHoleTableTableManager(_$AppDb db, $BlackHoleTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BlackHoleTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BlackHoleTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BlackHoleTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String?> name = const Value.absent(),
            Value<double?> massSolar = const Value.absent(),
            Value<String?> image = const Value.absent(),
            Value<int> galaxyId = const Value.absent(),
          }) =>
              BlackHoleCompanion(
            id: id,
            name: name,
            massSolar: massSolar,
            image: image,
            galaxyId: galaxyId,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String?> name = const Value.absent(),
            Value<double?> massSolar = const Value.absent(),
            Value<String?> image = const Value.absent(),
            required int galaxyId,
          }) =>
              BlackHoleCompanion.insert(
            id: id,
            name: name,
            massSolar: massSolar,
            image: image,
            galaxyId: galaxyId,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$BlackHoleTable, BlackHoleEntity>(table),
                    $$BlackHoleTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({galaxyId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (galaxyId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.galaxyId,
                    referencedTable:
                        $$BlackHoleTableReferences._galaxyIdTable(db),
                    referencedColumn:
                        $$BlackHoleTableReferences._galaxyIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$BlackHoleTableProcessedTableManager = ProcessedTableManager<
    _$AppDb,
    $BlackHoleTable,
    BlackHoleEntity,
    $$BlackHoleTableFilterComposer,
    $$BlackHoleTableOrderingComposer,
    $$BlackHoleTableAnnotationComposer,
    $$BlackHoleTableCreateCompanionBuilder,
    $$BlackHoleTableUpdateCompanionBuilder,
    (BlackHoleEntity, $$BlackHoleTableReferences),
    BlackHoleEntity,
    PrefetchHooks Function({bool galaxyId})>;
typedef $$PlanetsTableCreateCompanionBuilder = PlanetsCompanion Function({
  Value<int> id,
  Value<String?> name,
  Value<int?> moons,
  Value<String?> image,
  required int galaxyId,
});
typedef $$PlanetsTableUpdateCompanionBuilder = PlanetsCompanion Function({
  Value<int> id,
  Value<String?> name,
  Value<int?> moons,
  Value<String?> image,
  Value<int> galaxyId,
});

final class $$PlanetsTableReferences
    extends BaseReferences<_$AppDb, $PlanetsTable, PlanetsEntity> {
  $$PlanetsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $GalaxiesTable _galaxyIdTable(_$AppDb db) =>
      db.galaxies.createAlias('planets__galaxy_id__galaxies__id');

  $$GalaxiesTableProcessedTableManager get galaxyId {
    final $_column = $_itemColumn<int>('galaxy_id')!;

    final manager = $$GalaxiesTableTableManager($_db, $_db.galaxies)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_galaxyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$PlanetsTableFilterComposer extends Composer<_$AppDb, $PlanetsTable> {
  $$PlanetsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get moons => $composableBuilder(
      column: $table.moons, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get image => $composableBuilder(
      column: $table.image, builder: (column) => ColumnFilters(column));

  $$GalaxiesTableFilterComposer get galaxyId {
    final $$GalaxiesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.galaxyId,
        referencedTable: $db.galaxies,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$GalaxiesTableFilterComposer(
              $db: $db,
              $table: $db.galaxies,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PlanetsTableOrderingComposer extends Composer<_$AppDb, $PlanetsTable> {
  $$PlanetsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get moons => $composableBuilder(
      column: $table.moons, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get image => $composableBuilder(
      column: $table.image, builder: (column) => ColumnOrderings(column));

  $$GalaxiesTableOrderingComposer get galaxyId {
    final $$GalaxiesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.galaxyId,
        referencedTable: $db.galaxies,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$GalaxiesTableOrderingComposer(
              $db: $db,
              $table: $db.galaxies,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PlanetsTableAnnotationComposer
    extends Composer<_$AppDb, $PlanetsTable> {
  $$PlanetsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get moons =>
      $composableBuilder(column: $table.moons, builder: (column) => column);

  GeneratedColumn<String> get image =>
      $composableBuilder(column: $table.image, builder: (column) => column);

  $$GalaxiesTableAnnotationComposer get galaxyId {
    final $$GalaxiesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.galaxyId,
        referencedTable: $db.galaxies,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$GalaxiesTableAnnotationComposer(
              $db: $db,
              $table: $db.galaxies,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PlanetsTableTableManager extends RootTableManager<
    _$AppDb,
    $PlanetsTable,
    PlanetsEntity,
    $$PlanetsTableFilterComposer,
    $$PlanetsTableOrderingComposer,
    $$PlanetsTableAnnotationComposer,
    $$PlanetsTableCreateCompanionBuilder,
    $$PlanetsTableUpdateCompanionBuilder,
    (PlanetsEntity, $$PlanetsTableReferences),
    PlanetsEntity,
    PrefetchHooks Function({bool galaxyId})> {
  $$PlanetsTableTableManager(_$AppDb db, $PlanetsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlanetsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlanetsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlanetsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String?> name = const Value.absent(),
            Value<int?> moons = const Value.absent(),
            Value<String?> image = const Value.absent(),
            Value<int> galaxyId = const Value.absent(),
          }) =>
              PlanetsCompanion(
            id: id,
            name: name,
            moons: moons,
            image: image,
            galaxyId: galaxyId,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String?> name = const Value.absent(),
            Value<int?> moons = const Value.absent(),
            Value<String?> image = const Value.absent(),
            required int galaxyId,
          }) =>
              PlanetsCompanion.insert(
            id: id,
            name: name,
            moons: moons,
            image: image,
            galaxyId: galaxyId,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$PlanetsTable, PlanetsEntity>(table),
                    $$PlanetsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({galaxyId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (galaxyId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.galaxyId,
                    referencedTable:
                        $$PlanetsTableReferences._galaxyIdTable(db),
                    referencedColumn:
                        $$PlanetsTableReferences._galaxyIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$PlanetsTableProcessedTableManager = ProcessedTableManager<
    _$AppDb,
    $PlanetsTable,
    PlanetsEntity,
    $$PlanetsTableFilterComposer,
    $$PlanetsTableOrderingComposer,
    $$PlanetsTableAnnotationComposer,
    $$PlanetsTableCreateCompanionBuilder,
    $$PlanetsTableUpdateCompanionBuilder,
    (PlanetsEntity, $$PlanetsTableReferences),
    PlanetsEntity,
    PrefetchHooks Function({bool galaxyId})>;

class $AppDbManager {
  final _$AppDb _db;
  $AppDbManager(this._db);
  $$GalaxiesTableTableManager get galaxies =>
      $$GalaxiesTableTableManager(_db, _db.galaxies);
  $$BlackHoleTableTableManager get blackHole =>
      $$BlackHoleTableTableManager(_db, _db.blackHole);
  $$PlanetsTableTableManager get planets =>
      $$PlanetsTableTableManager(_db, _db.planets);
}
