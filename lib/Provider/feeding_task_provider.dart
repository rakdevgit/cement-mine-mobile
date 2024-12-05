import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/feeding_task_model.dart';

import '../models/pre_feeding_data_model.dart' as preFeedingDataModel;
import '../models/shift_predata_model.dart' as preShiftData;
import 'lock_provider.dart';

class FeedingTaskForm extends StateNotifier<FeedingTaskModel> {
  FeedingTaskForm()
      : super(FeedingTaskModel(
          id: null,
          dumper: null,
          dumperOperator: null,
          loading: null,
          loadingOperator: null,
          loadingStartTime: null,
          minerals: null,
          plantId: null,
          stockpile: null,
          pitId: null,
          shift: null,
          section: null,
        ));

  void setId(String value) {
    state = state.copyWith(id: value);
  }

  void setPlantId(preFeedingDataModel.PlantId value) {
    state = state.copyWith(plantId: value);
  }

  void setStockpile(preFeedingDataModel.StockpileId value) {
    state = state.copyWith(stockpile: value);
  }

  void setLoadingUnit(preFeedingDataModel.Loading value) {
    state = state.copyWith(loading: value);
  }

  void setLoadingOperator(preFeedingDataModel.LoadingOperator value) {
    state = state.copyWith(loadingOperator: value);
  }

  void setMinerals(String value) {
    state = state.copyWith(minerals: value);
  }

  void setDumper(preFeedingDataModel.Dumper value) {
    state = state.copyWith(dumper: value);
  }

  void setDumperOperator(preFeedingDataModel.DumperOperator value) {
    state = state.copyWith(dumperOperator: value);
  }

  void setLoadingStartTime(String value) {
    state = state.copyWith(loadingStartTime: value);
  }

  // void setPitId(String value) {
  //   state = state.copyWith(pitId: value);
  // }

  void setSection(String value) {
    state = state.copyWith(section: value);
  }

  void setShift(String value) {
    state = state.copyWith(shift: value);
  }

  void setLoading(preShiftData.LoadingUnit value) {
    state = state.copyWith(loadingUnitData: null);
  }

  void setPitData(preShiftData.Pit value) {
    state = state.copyWith(pitId: null);
  }

  void reset(WidgetRef ref) {
    final lockState = ref.read(lockProvider);
    state = FeedingTaskModel(
      id: null,
      plantId: lockState.plantIdFixed ? state.plantId : null,
      stockpile: lockState.stockpile ? state.stockpile : null,
      loading: lockState.loadingUnitisFixed ? state.loading : null,
      loadingOperator:
          lockState.loadingOperatorisFixed ? state.loadingOperator : null,
      loadingStartTime: state.loadingStartTime,
      dumper: null,
      dumperOperator: null,
      minerals: lockState.minerals ? state.minerals : null,
      pitId: lockState.pitId ? state.pitId : null,
      shift: lockState.shift ? state.shift : null,
      section: lockState.sectionFixed ? state.section : null,
    );
  }
}

final feedingTaskFormProvider =
    StateNotifierProvider<FeedingTaskForm, FeedingTaskModel>((ref) {
  return FeedingTaskForm();
});
