import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:oremetrics/models/initial_form_model.dart' as initialformmodel;

import '../models/shift_predata_model.dart';
import '../models/task_model.dart';
import 'lock_provider.dart';

class TaskForm extends StateNotifier<TaskModel> {
  TaskForm()
      : super(TaskModel(
            id: null,
            section: null,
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
            plant: null,
            destination: null,
            moistureContent: null));

  void setId(String value) {
    state = state.copyWith(id: value);
  }

  void setpit(initialformmodel.Pit value) {
    state = state.copyWith(pit: value);
  }

  void setPitBenchLocation(initialformmodel.Bench value) {
    state = state.copyWith(pitBenchLocation: value);
  }

  void setloadingUnit(initialformmodel.ShiftData value) {
    state = state.copyWith(loadingUnit: value);
  }

  void setLoadingOperator(initialformmodel.Operator value) {
    state = state.copyWith(loadingOperator: value);
  }

  void setMaterial(String value) {
    state = state.copyWith(material: value);
  }

  void setSubGrade(String value) {
    state = state.copyWith(subGrade: value);
  }

  void setdumper(initialformmodel.Dumper value) {
    state = state.copyWith(dumper: value);
  }

  void setDumperOperator(initialformmodel.Operator value) {
    state = state.copyWith(dumperOperator: value);
  }

  void setLoadingStartTime(String value) {
    state = state.copyWith(loadingStartTime: value);
  }

  void setLoadingEndTime(String value) {
    state = state.copyWith(loadingEndTime: value);
  }

  void setDestination(initialformmodel.Destination value) {
    state = state.copyWith(destination: value);
  }

  void setPlant(initialformmodel.Plant value) {
    state = state.copyWith(plant: value);
  }

  void setLoading(LoadingUnit value) {
    state = state.copyWith(loadingUnit: null);
  }

  void setSection(String value) {
    state = state.copyWith(section: value);
  }

  void setMoistureContent(String value) {
    state = state.copyWith(moistureContent: value);
  }

  void reset(WidgetRef ref) {
    final lockState = ref.read(lockProvider);
    state = TaskModel(
        id: null,
        pit: lockState.pitisFixed ? state.pit : null,
        plant: lockState.plant ? state.plant : null,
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
        destination: null,
        moistureContent: null,
        section: null);
  }
}

final taskFormProvider = StateNotifierProvider<TaskForm, TaskModel>((ref) {
  return TaskForm();
});
