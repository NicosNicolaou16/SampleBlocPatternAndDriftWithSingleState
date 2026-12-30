import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:sampleblocpatternanddriftwithsinglestate/data/database/entities/galaxies_entity.dart';
import 'package:sampleblocpatternanddriftwithsinglestate/utils/apis/apis.dart';
import 'package:sampleblocpatternanddriftwithsinglestate/utils/get_it_dependencies_injection.dart';

class GalaxiesServiceResponse {
  List<GalaxiesEntity>? galaxiesEntityList;
  int? statusCode;
  String? statusMessage;
  DioException? dioException;

  GalaxiesServiceResponse({
    this.galaxiesEntityList,
    this.statusCode,
    this.statusMessage,
    this.dioException,
  });
}

class GalaxiesService {
  Future<GalaxiesServiceResponse> getGalaxies() async {
    return getIt
        .get<Dio>()
        .get<String>(
      Api.galaxiesUrl,
      options: Options(responseType: ResponseType.plain),
    )
        .then((response) {
      if (response.statusCode! == 200 || response.statusCode! == 201) {
        // GitHub raw returns text/plain, so the JSON must be decoded here
        return GalaxiesServiceResponse(
            galaxiesEntityList:
            GalaxiesEntity.fromJsonList(jsonDecode(response.data!)));
      } else {
        return GalaxiesServiceResponse(
            statusMessage: response.statusMessage,
            statusCode: response.statusCode);
      }
    }).catchError((err) async {
      return GalaxiesServiceResponse(
          dioException: err is DioException ? err : null);
    });
  }
}