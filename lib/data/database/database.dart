import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:sampleblocpatternanddriftwithsinglestate/data/database/entities/planets_entity.dart';
import 'package:sampleblocpatternanddriftwithsinglestate/data/database/entities/black_hole_entity.dart';
import 'package:sampleblocpatternanddriftwithsinglestate/data/database/entities/galaxies_entity.dart';

part 'database.g.dart';

@DriftDatabase(tables: [Galaxies, BlackHole, Planets])
class AppDb extends _$AppDb {
  AppDb() : super(_openConnection());

  @override
  int get schemaVersion => 1;
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'db.sqlite'));

    return NativeDatabase.createInBackground(file);
  });
}
