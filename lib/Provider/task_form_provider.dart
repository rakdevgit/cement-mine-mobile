import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:oremetrics/models/initial_form_model.dart';

import '../models/task_model.dart';
import 'lock_provider.dart';

class TaskForm extends StateNotifier<TaskModel> {
  TaskForm()
      : super(TaskModel(
            id: null,
            pit: null,
            pitBenchLocation: null,
            loadingUnit: null,
            loadingOperator: null,
            material: null,
            subGrade: null,
            dumper: null,
            dumperOperator: null,
            loadingStartTime: null,
            loadingEndTime: null,
            destination: null));

  void setId(String value) {
    state = state.copyWith(id: value);
  }

  void setpit(Pit value) {
    state = state.copyWith(pit: value);
  }

  void setPitBenchLocation(Bench value) {
    state = state.copyWith(pitBenchLocation: value);
  }

  void setloadingUnit(Loading value) {
    state = state.copyWith(loadingUnit: value);
  }

  void setLoadingOperator(Operator value) {
    state = state.copyWith(loadingOperator: value);
  }

  void setMaterial(String value) {
    state = state.copyWith(material: value);
  }

  void setSubGrade(String value) {
    state = state.copyWith(subGrade: value);
  }

  void setdumper(Dumper value) {
    state = state.copyWith(dumper: value);
  }

  void setDumperOperator(Operator value) {
    state = state.copyWith(dumperOperator: value);
  }

  void setLoadingStartTime(String value) {
    state = state.copyWith(loadingStartTime: value);
  }

  void setLoadingEndTime(String value) {
    state = state.copyWith(loadingEndTime: value);
  }

  void setDestination(Destination value) {
    state = state.copyWith(destination: value);
  }

  void reset(WidgetRef ref) {
    final lockState = ref.read(lockProvider);
    state = TaskModel(
        id: null,
        pit: lockState.pitisFixed ? state.pit : null,
        pitBenchLocation:
            lockState.pitBenchLocationisFixed ? state.pitBenchLocation : null,
        loadingUnit: lockState.loadingUnitisFixed ? state.loadingUnit : null,
        loadingOperator:
            lockState.loadingOperatorisFixed ? state.loadingOperator : null,
        material: null,
        subGrade: null,
        dumper: null,
        dumperOperator: null,
        loadingStartTime: null,
        loadingEndTime: null,
        destination: null);
  }
}

final taskFormProvider = StateNotifierProvider<TaskForm, TaskModel>((ref) {
  return TaskForm();
});
