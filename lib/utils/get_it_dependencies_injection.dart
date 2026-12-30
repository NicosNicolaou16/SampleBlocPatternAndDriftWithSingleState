import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:sampleblocpatternanddriftwithsinglestate/data/database/database.dart';
import 'package:sampleblocpatternanddriftwithsinglestate/data/repositories/galaxies_repository.dart';
import 'package:sampleblocpatternanddriftwithsinglestate/domain/remote/galaxies_service.dart';
import 'package:sampleblocpatternanddriftwithsinglestate/views/galaxies_screen/galaxies_bloc/galaxies_bloc.dart';
import 'package:sampleblocpatternanddriftwithsinglestate/views/galaxy_details_screen/galaxy_details_bloc/galaxy_details_bloc.dart';

final getIt = GetIt.instance;

class GetItDependenciesInjection {
  void getItSetup() {
    getIt.registerLazySingleton<Dio>(() => Dio());
    getIt.registerLazySingleton<AppDb>(() => AppDb());
    getIt.registerFactory<GalaxiesBloc>(() => GalaxiesBloc());
    getIt.registerFactory<GalaxyDetailsBloc>(() => GalaxyDetailsBloc());
    getIt.registerFactory<GalaxiesService>(() => GalaxiesService());
    getIt.registerFactory<GalaxiesRepository>(() => GalaxiesRepository());
  }
}