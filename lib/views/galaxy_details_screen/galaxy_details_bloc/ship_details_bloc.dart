import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sampleblocpatternanddriftwithsinglestate/data/models/galaxy_details/galaxy_details_data_model.dart';
import 'package:sampleblocpatternanddriftwithsinglestate/views/galaxy_details_screen/galaxy_details_bloc/galaxy_details_events.dart';
import 'package:sampleblocpatternanddriftwithsinglestate/views/galaxy_details_screen/galaxy_details_bloc/galaxy_details_states.dart';

class ShipDetailsBloc extends Bloc<ShipDetailsEvents, ShipDetailsStates> {
  ShipDetailsBloc() : super(ShipDetailsStates()) {
    on<ShipDetailsLocalQuery>(_onShipsLocalSearch);
  }

  Future<void> _onShipsLocalSearch(
    ShipDetailsLocalQuery event,
    Emitter<ShipDetailsStates> emit,
  ) async {
    if (event.shipId != "-1") {
      emit(state.copyWith(
          shipDetailsStatus: ShipDetailsStatus.loaded,
          shipDetailsDataModelList:
              await ShipDetailsDataModel.createShipDetailsDataModel(
                  event.shipId)));
    } else {
      emit(state.copyWith(
        shipDetailsStatus: ShipDetailsStatus.error,
      ));
    }
  }
}
