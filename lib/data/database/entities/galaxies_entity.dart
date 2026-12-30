import 'package:drift/drift.dart';
import 'package:sampleblocpatternanddriftwithsinglestate/data/database/database.dart';
import 'package:sampleblocpatternanddriftwithsinglestate/data/database/entities/black_hole_entity.dart';
import 'package:sampleblocpatternanddriftwithsinglestate/data/database/entities/planets_entity.dart';
import 'package:sampleblocpatternanddriftwithsinglestate/utils/get_it_dependencies_injection.dart';

@UseRowClass(GalaxiesEntity)
class Galaxies extends Table {
  IntColumn get id => integer()();

  TextColumn get name => text().nullable()();

  TextColumn get galaxyType => text().nullable()();

  TextColumn get image => text().nullable()();

  @override
  Set<Column>? get primaryKey => {id};
}

class GalaxiesEntity {
  int? id;
  String? name;
  String? galaxyType;
  String? image;
  BlackHoleEntity? blackHoleEntity;
  List<PlanetsEntity>? planetsEntityList;

  GalaxiesEntity({
    this.id,
    this.name,
    this.galaxyType,
    this.image,
    this.blackHoleEntity,
    this.planetsEntityList,
  });

  GalaxiesEntity.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    name = json["name"];
    galaxyType = json["type"];
    image = json["image"];
    if (json["black_hole"] != null) {
      blackHoleEntity = BlackHoleEntity.fromJson(json["black_hole"]);
    }
    planetsEntityList = PlanetsEntity.fromJsonList(json["planets"]);
  }

  static List<GalaxiesEntity> fromJsonList(List? json) {
    List<GalaxiesEntity> galaxiesEntityList;
    if (json != null) {
      galaxiesEntityList =
          List<GalaxiesEntity>.from(json.map((e) => GalaxiesEntity.fromJson(e)))
              .toList();
    } else {
      return [];
    }
    return galaxiesEntityList;
  }

  GalaxiesCompanion toCompanion() {
    return GalaxiesCompanion(
      id: Value(id ?? -1),
      name: Value(name ?? ""),
      galaxyType: Value(galaxyType ?? ""),
      image: Value(image ?? ""),
    );
  }

  static Future<List<GalaxiesEntity>> saveGalaxies(
      List<GalaxiesEntity> galaxiesEntityList) async {
    AppDb appDb = getIt.get<AppDb>();
    await BlackHoleEntity.deleteAllBlackHoles(appDb);
    await PlanetsEntity.deleteAllPlanets(appDb);
    await Future.forEach(galaxiesEntityList,
            (GalaxiesEntity galaxiesEntity) async {
          BlackHoleEntity? blackHoleEntity = galaxiesEntity.blackHoleEntity;
          if (blackHoleEntity != null) {
            await BlackHoleEntity.saveBlackHole(
                blackHoleEntity, galaxiesEntity.id ?? -1);
          }
          List<PlanetsEntity>? planetsEntityList = galaxiesEntity.planetsEntityList;
          if (planetsEntityList != null) {
            await PlanetsEntity.savePlanets(
                planetsEntityList, galaxiesEntity.id ?? -1);
          }
          await appDb
              .into(appDb.galaxies)
              .insertOnConflictUpdate(galaxiesEntity.toCompanion());
        });
    return galaxiesEntityList;
  }

  static Future<List<GalaxiesEntity>> getAllGalaxies() async {
    AppDb appDb = getIt.get<AppDb>();
    List<GalaxiesEntity> galaxiesEntityList =
    await appDb.select(appDb.galaxies).get();
    await Future.forEach(galaxiesEntityList,
            (GalaxiesEntity galaxiesEntity) async {
          galaxiesEntity.blackHoleEntity =
          await BlackHoleEntity.getBlackHoleByGalaxyId(galaxiesEntity.id ?? -1);
          galaxiesEntity.planetsEntityList =
          await PlanetsEntity.getAllPlanetsByGalaxyId(galaxiesEntity.id ?? -1);
        });
    return galaxiesEntityList;
  }

  static Future<GalaxiesEntity?> getGalaxyById(int galaxyId) async {
    AppDb appDb = getIt.get<AppDb>();
    GalaxiesEntity? galaxiesEntity = await (appDb.select(appDb.galaxies)
      ..where((tbl) => tbl.id.equals(galaxyId)))
        .getSingleOrNull();
    galaxiesEntity?.blackHoleEntity =
    await BlackHoleEntity.getBlackHoleByGalaxyId(galaxyId);
    galaxiesEntity?.planetsEntityList =
    await PlanetsEntity.getAllPlanetsByGalaxyId(galaxyId);
    return galaxiesEntity;
  }

  static Future<List<GalaxiesEntity>> getGalaxiesByName(String name) async {
    AppDb appDb = getIt.get<AppDb>();
    List<GalaxiesEntity> galaxiesEntityList =
    await (appDb.select(appDb.galaxies)
      ..where((tbl) => tbl.name.like("%$name%")))
        .get();
    await Future.forEach(galaxiesEntityList,
            (GalaxiesEntity galaxiesEntity) async {
          galaxiesEntity.blackHoleEntity =
          await BlackHoleEntity.getBlackHoleByGalaxyId(galaxiesEntity.id ?? -1);
          galaxiesEntity.planetsEntityList =
          await PlanetsEntity.getAllPlanetsByGalaxyId(galaxiesEntity.id ?? -1);
        });
    return galaxiesEntityList;
  }
}