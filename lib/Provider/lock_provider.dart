import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:oremetrics/models/lock_model.dart';

class Lock extends StateNotifier<LockModel> {
  Lock()
      : super(LockModel(
          pitisFixed: false,
          pitBenchLocationisFixed: false,
          loadingUnitisFixed: false,
          loadingOperatorisFixed: false,
          plantIdFixed: false,
          stockpile: false,
          minerals: false,
          dumper: false,
          pitId: false,
          shift: false,
          sectionFixed: false,
          plant: false,
          moistureContent: false,
        ));

  void fixPitID(bool value) {
    state = state.copyWith(pitisFixed: value);
  }

  void fixPitBenchLocation(bool value) {
    state = state.copyWith(pitBenchLocationisFixed: value);
  }

  void fixLoadingUnitID(bool value) {
    state = state.copyWith(loadingUnitisFixed: value);
  }

  void fixLoadingOperator(bool value) {
    state = state.copyWith(loadingOperatorisFixed: value);
  }

  void fixPlantID(bool value) {
    state = state.copyWith(plantIdFixed: value);
  }

  void fixStockpile(bool value) {
    state = state.copyWith(stockpile: value);
  }

  void fixMinerals(bool value) {
    state = state.copyWith(minerals: value);
  }

  void fixDumper(bool value) {
    state = state.copyWith(dumper: value);
  }

  void fixPitId(bool value) {
    state = state.copyWith(pitId: value);
  }

  void fixShift(bool value) {
    state = state.copyWith(shift: value);
  }

  void fixSection(bool value) {
    state = state.copyWith(sectionFixed: value);
  }

  void fixPlant(bool value) {
    state = state.copyWith(plant: value);
  }

  void fixMoistureContent(bool value) {
    state = state.copyWith(moistureContent: value);
  }
}

final lockProvider = StateNotifierProvider<Lock, LockModel>((ref) {
  return Lock();
});
