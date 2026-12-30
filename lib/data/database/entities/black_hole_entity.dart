import 'package:drift/drift.dart';
import 'package:sampleblocpatternanddriftwithsinglestate/data/database/database.dart';
import 'package:sampleblocpatternanddriftwithsinglestate/data/database/entities/galaxies_entity.dart';
import 'package:sampleblocpatternanddriftwithsinglestate/utils/get_it_dependencies_injection.dart';

@UseRowClass(BlackHoleEntity)
class BlackHole extends Table {
  IntColumn get id => integer()();

  TextColumn get name => text().nullable()();

  RealColumn get massSolar => real().nullable()();

  TextColumn get image => text().nullable()();

  IntColumn get galaxyId => integer().unique().references(Galaxies, #id)();

  @override
  Set<Column>? get primaryKey => {id};
}

class BlackHoleEntity {
  int? id;
  String? name;
  double? massSolar;
  String? image;
  int? galaxyId;

  BlackHoleEntity({
    this.id,
    this.name,
    this.massSolar,
    this.image,
    this.galaxyId,
  });

  BlackHoleEntity.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    name = json["name"];
    massSolar = (json["mass_solar"] as num?)?.toDouble();
    image = json["image"];
  }

  BlackHoleCompanion toCompanion(int galaxyId) {
    return BlackHoleCompanion(
      id: Value(id ?? -1),
      name: Value(name ?? ""),
      massSolar: Value(massSolar ?? -1),
      image: Value(image ?? ""),
      galaxyId: Value(galaxyId),
    );
  }

  static Future<void> deleteAllBlackHoles(AppDb appDb) async {
    await appDb.delete(appDb.blackHole).go();
  }

  static Future<BlackHoleEntity> saveBlackHole(
      BlackHoleEntity blackHoleEntity, int galaxyId) async {
    AppDb appDb = getIt.get<AppDb>();
    await appDb
        .into(appDb.blackHole)
        .insertOnConflictUpdate(blackHoleEntity.toCompanion(galaxyId));
    return blackHoleEntity;
  }

  static Future<BlackHoleEntity?> getBlackHoleByGalaxyId(int galaxyId) async {
    AppDb appDb = getIt.get<AppDb>();
    BlackHoleEntity? blackHoleEntity = await (appDb.select(appDb.blackHole)
      ..where((tbl) => tbl.galaxyId.equals(galaxyId)))
        .getSingleOrNull();
    return blackHoleEntity;
  }
}