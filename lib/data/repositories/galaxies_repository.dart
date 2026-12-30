import 'package:sampleblocpatternanddriftwithsinglestate/data/database/entities/galaxies_entity.dart';
import 'package:sampleblocpatternanddriftwithsinglestate/domain/remote/galaxies_service.dart';
import 'package:sampleblocpatternanddriftwithsinglestate/utils/get_it_dependencies_injection.dart';

class GalaxiesRepository {
  final GalaxiesService _galaxiesService = getIt.get<GalaxiesService>();

  Future<GalaxiesServiceResponse> requestAndSaveDataLocal() async {
    GalaxiesServiceResponse? galaxiesServiceResponse =
    await _galaxiesService.getGalaxies();
    if (galaxiesServiceResponse.galaxiesEntityList != null) {
      await saveGalaxiesOnLocalDatabase(
          galaxiesServiceResponse.galaxiesEntityList);
    }
    return galaxiesServiceResponse;
  }

  Future<void> saveGalaxiesOnLocalDatabase(
      List<GalaxiesEntity>? galaxiesEntityList) async {
    if (galaxiesEntityList != null) {
      await GalaxiesEntity.saveGalaxies(galaxiesEntityList);
    }
  }
}