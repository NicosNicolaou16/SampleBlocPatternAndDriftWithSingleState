import 'package:drift/drift.dart';
import 'package:sampleblocpatternanddriftwithsinglestate/data/database/database.dart';
import 'package:sampleblocpatternanddriftwithsinglestate/data/database/entities/galaxies_entity.dart';
import 'package:sampleblocpatternanddriftwithsinglestate/utils/get_it_dependencies_injection.dart';

@UseRowClass(PlanetsEntity)
class Planets extends Table {
  IntColumn get id => integer()();

  TextColumn get name => text().nullable()();

  IntColumn get moons => integer().nullable()();

  TextColumn get image => text().nullable()();

  IntColumn get galaxyId => integer().references(Galaxies, #id)();

  @override
  Set<Column>? get primaryKey => {id};
}

class PlanetsEntity {
  int? id;
  String? name;
  int? moons;
  String? image;
  int? galaxyId;

  PlanetsEntity({
    this.id,
    this.name,
    this.moons,
    this.image,
    this.galaxyId,
  });

  PlanetsEntity.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    name = json["name"];
    moons = json["moons"];
    image = json["image"];
  }

  static List<PlanetsEntity> fromJsonList(List? json) {
    List<PlanetsEntity> planetsEntityList;
    if (json != null) {
      planetsEntityList =
          List<PlanetsEntity>.from(json.map((e) => PlanetsEntity.fromJson(e)))
              .toList();
    } else {
      return [];
    }
    return planetsEntityList;
  }

  PlanetsCompanion toCompanion(int galaxyId) {
    return PlanetsCompanion(
      id: Value(id ?? -1),
      name: Value(name ?? ""),
      moons: Value(moons ?? -1),
      image: Value(image ?? ""),
      galaxyId: Value(galaxyId),
    );
  }

  static Future<void> deleteAllPlanets(AppDb appDb) async {
    await appDb.delete(appDb.planets).go();
  }

  static Future<List<PlanetsEntity>> savePlanets(
      List<PlanetsEntity> planetsEntityList, int galaxyId) async {
    AppDb appDb = getIt.get<AppDb>();
    await Future.forEach(planetsEntityList,
            (PlanetsEntity planetsEntity) async {
          await appDb
              .into(appDb.planets)
              .insertOnConflictUpdate(planetsEntity.toCompanion(galaxyId));
        });
    return planetsEntityList;
  }

  static Future<List<PlanetsEntity>> getAllPlanetsByGalaxyId(
      int galaxyId) async {
    AppDb appDb = getIt.get<AppDb>();
    List<PlanetsEntity> planetsEntityList = await (appDb.select(appDb.planets)
      ..where((tbl) => tbl.galaxyId.equals(galaxyId)))
        .get();
    return planetsEntityList;
  }
}