import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/task_model.dart';
import 'lock_provider.dart';

class TaskForm extends StateNotifier<TaskModel> {
  TaskForm()
      : super(TaskModel(
            pitID: null,
            pitBenchLocation: null,
            loadingUnitID: null,
            loadingOperator: null,
            material: null,
            subGrade: null,
            dumperID: null,
            dumperOperator: null,
            loadingStartTime: null,
            loadingEndTime: null,
            destination: null));

  void setPitID(String value) {
    state = state.copyWith(pitID: value);
  }

  void setPitBenchLocation(String value) {
    state = state.copyWith(pitBenchLocation: value);
  }

  void setLoadingUnitID(String value) {
    state = state.copyWith(loadingUnitID: value);
  }

  void setLoadingOperator(String value) {
    state = state.copyWith(loadingOperator: value);
  }

  void setMaterial(String value) {
    state = state.copyWith(material: value);
  }

  void setSubGrade(String value) {
    state = state.copyWith(subGrade: value);
  }

  void setDumperID(String value) {
    state = state.copyWith(dumperID: value);
  }

  void setDumperOperator(String value) {
    state = state.copyWith(dumperOperator: value);
  }

  void setLoadingStartTime(String value) {
    state = state.copyWith(loadingStartTime: value);
  }

  void setLoadingEndTime(String value) {
    state = state.copyWith(loadingEndTime: value);
  }

  void setDestination(String value) {
    state = state.copyWith(destination: value);
  }

  void reset(WidgetRef ref) {
    final lockState = ref.read(lockProvider);
    state = TaskModel(
        pitID: lockState.pitIDisFixed ? state.pitID : null,
        pitBenchLocation:
            lockState.pitBenchLocationisFixed ? state.pitBenchLocation : null,
        loadingUnitID:
            lockState.loadingUnitIDisFixed ? state.loadingUnitID : null,
        loadingOperator:
            lockState.loadingOperatorisFixed ? state.loadingOperator : null,
        material: null,
        subGrade: null,
        dumperID: null,
        dumperOperator: null,
        loadingStartTime: null,
        loadingEndTime: null,
        destination: null);
  }
}

final taskFormProvider = StateNotifierProvider<TaskForm, TaskModel>((ref) {
  return TaskForm();
});
