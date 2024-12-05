import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/task_model.dart';

class Trips extends StateNotifier<List<TaskModel>> {
  Trips() : super([]);

  void addTrip(TaskModel trip) {
    state = [...state, trip];
  }

  void removeTrip(TaskModel trip) {
    state = state.where((element) => element != trip).toList();
  }

  void updateTrip(TaskModel trip, TaskModel newTrip) {
    state = state.map((e) => e == trip ? newTrip : e).toList();
  }

  void clearTrips() {
    state = [];
  }
}

final tripsProvider = StateNotifierProvider<Trips, List<TaskModel>>((ref) {
  return Trips();
});
