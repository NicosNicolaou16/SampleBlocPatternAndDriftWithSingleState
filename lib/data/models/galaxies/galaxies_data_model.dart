import 'package:sampleblocpatternanddriftwithsinglestate/data/database/entities/galaxies_entity.dart';

class GalaxiesDataModel {
  final GalaxiesEntity galaxiesEntity;

  GalaxiesDataModel(this.galaxiesEntity);

  static Future<List<GalaxiesDataModel>> createGalaxiesDataModel(
      List<GalaxiesEntity> galaxiesEntityList) async {
    List<GalaxiesDataModel> galaxiesDataModelList = [];

    await Future.forEach(galaxiesEntityList, (GalaxiesEntity galaxiesEntity) {
      galaxiesDataModelList.add(GalaxiesDataModel(galaxiesEntity));
    });

    return galaxiesDataModelList;
  }
}