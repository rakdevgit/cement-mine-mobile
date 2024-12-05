import 'package:flutter_riverpod/flutter_riverpod.dart';

class TaskSteps extends StateNotifier<int> {
  TaskSteps() : super(1);
  void increment() => state++;
}

final currentStepProvider = StateNotifierProvider<TaskSteps, int>((ref) {
  return TaskSteps();
});
