import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sampleblocpatternanddriftwithsinglestate/data/database/entities/galaxies_entity.dart';
import 'package:sampleblocpatternanddriftwithsinglestate/data/models/galaxies/galaxies_data_model.dart';
import 'package:sampleblocpatternanddriftwithsinglestate/data/repositories/galaxies_repository.dart';
import 'package:sampleblocpatternanddriftwithsinglestate/utils/error_handling.dart';
import 'package:sampleblocpatternanddriftwithsinglestate/utils/get_it_dependencies_injection.dart';
import 'package:sampleblocpatternanddriftwithsinglestate/views/galaxies_screen/galaxies_bloc/galaxies_events.dart';
import 'package:sampleblocpatternanddriftwithsinglestate/views/galaxies_screen/galaxies_bloc/galaxies_states.dart';

class GalaxiesBloc extends Bloc<GalaxiesEvents, GalaxiesStates> {
  final GalaxiesRepository _galaxiesRepository =
  getIt.get<GalaxiesRepository>();

  GalaxiesBloc() : super(GalaxiesStates()) {
    on<GalaxiesFetchData>(_onGalaxiesFetched);
    on<GalaxiesFromLocalDatabase>(_galaxiesFromLocalDatabase);
    on<GalaxiesLocalSearch>(_onGalaxiesLocalSearch);
  }

  Future<void> _onGalaxiesFetched(
      GalaxiesFetchData event,
      Emitter<GalaxiesStates> emit,
      ) async {
    emit(state.copyWith(galaxiesStatus: GalaxiesStatus.loading));
    await _galaxiesRepository
        .requestAndSaveDataLocal()
        .then((galaxiesServiceResponse) async {
      if (galaxiesServiceResponse.galaxiesEntityList != null) {
        List<GalaxiesDataModel> galaxiesDataModelList =
        await GalaxiesDataModel.createGalaxiesDataModel(
            galaxiesServiceResponse.galaxiesEntityList!);
        emit(state.copyWith(
            galaxiesStatus: GalaxiesStatus.loaded,
            galaxiesDataModelList: galaxiesDataModelList));
      } else {
        emit(state.copyWith(
          error: ErrorHandling.getErrorMessage(
              galaxiesServiceResponse.dioException,
              galaxiesServiceResponse.statusMessage,
              galaxiesServiceResponse.statusCode ?? -1),
          statusCode: -1,
          galaxiesStatus: GalaxiesStatus.error,
        ));
      }
    });
  }

  Future<void> _galaxiesFromLocalDatabase(
      GalaxiesFromLocalDatabase event,
      Emitter<GalaxiesStates> emit,
      ) async {
    emit(state.copyWith(galaxiesStatus: GalaxiesStatus.loading));
    List<GalaxiesEntity> galaxiesEntityList =
    await GalaxiesEntity.getAllGalaxies();
    List<GalaxiesDataModel> galaxiesDataModelList =
    await GalaxiesDataModel.createGalaxiesDataModel(galaxiesEntityList);
    emit(state.copyWith(
        galaxiesStatus: GalaxiesStatus.loaded,
        galaxiesDataModelList: galaxiesDataModelList));
  }

  Future<void> _onGalaxiesLocalSearch(
      GalaxiesLocalSearch event,
      Emitter<GalaxiesStates> emit,
      ) async {
    List<GalaxiesEntity> galaxiesEntityList =
    await GalaxiesEntity.getGalaxiesByName(event.searchText ?? "");
    List<GalaxiesDataModel>? galaxiesDataModelList =
    await GalaxiesDataModel.createGalaxiesDataModel(galaxiesEntityList);
    emit(state.copyWith(
        galaxiesStatus: GalaxiesStatus.loaded,
        galaxiesDataModelList: galaxiesDataModelList));
  }
}