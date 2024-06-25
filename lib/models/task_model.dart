import 'package:oremetrics/models/initial_form_model.dart';

class TaskModel {
  String? id;
  Pit? pit;
  Bench? pitBenchLocation;
  Loading? loadingUnit;
  Operator? loadingOperator;
  String? material;
  String? subGrade;
  Dumper? dumper;
  Operator? dumperOperator;
  String? loadingStartTime;
  String? loadingEndTime;
  Destination? destination;

  TaskModel({
    required this.id,
    required this.pit,
    required this.pitBenchLocation,
    required this.loadingUnit,
    required this.loadingOperator,
    required this.material,
    required this.subGrade,
    required this.dumper,
    required this.dumperOperator,
    required this.loadingStartTime,
    required this.loadingEndTime,
    required this.destination,
  });

  TaskModel copyWith({
    String? id,
    Pit? pit,
    Bench? pitBenchLocation,
    Loading? loadingUnit,
    Operator? loadingOperator,
    String? material,
    String? subGrade,
    Dumper? dumper,
    Operator? dumperOperator,
    String? loadingStartTime,
    String? loadingEndTime,
    Destination? destination,
  }) {
    return TaskModel(
      id: id ?? this.id,
      pit: pit ?? this.pit,
      pitBenchLocation: pitBenchLocation?.benchName == 'null'
          ? null
          : pitBenchLocation ?? this.pitBenchLocation,
      loadingUnit: loadingUnit ?? this.loadingUnit,
      loadingOperator: loadingOperator ?? this.loadingOperator,
      material: material ?? this.material,
      subGrade: subGrade == 'null' ? null : subGrade ?? this.subGrade,
      dumper: dumper ?? this.dumper,
      dumperOperator: dumperOperator ?? this.dumperOperator,
      loadingStartTime: loadingStartTime ?? this.loadingStartTime,
      loadingEndTime: loadingEndTime ?? this.loadingEndTime,
      destination: destination ?? this.destination,
    );
  }
}
