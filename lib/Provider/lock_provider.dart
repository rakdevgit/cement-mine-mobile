import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:oremetrics/models/lock_model.dart';

class Lock extends StateNotifier<LockModel> {
  Lock()
      : super(LockModel(
          pitIDisFixed: false,
          pitBenchLocationisFixed: false,
          loadingUnitIDisFixed: false,
          loadingOperatorisFixed: false,
        ));

  void fixPitID(bool value) {
    state = state.copyWith(pitIDisFixed: value);
  }

  void fixPitBenchLocation(bool value) {
    state = state.copyWith(pitBenchLocationisFixed: value);
  }

  void fixLoadingUnitID(bool value) {
    state = state.copyWith(loadingUnitIDisFixed: value);
  }

  void fixLoadingOperator(bool value) {
    state = state.copyWith(loadingOperatorisFixed: value);
  }
}

final lockProvider = StateNotifierProvider<Lock, LockModel>((ref) {
  return Lock();
});
