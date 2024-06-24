class TaskModel {
  String? pitID;
  String? pitBenchLocation;
  String? loadingUnitID;
  String? loadingOperator;
  String? material;
  String? subGrade;
  String? dumperID;
  String? dumperOperator;
  String? loadingStartTime;
  String? loadingEndTime;
  String? destination;

  TaskModel({
    required this.pitID,
    required this.pitBenchLocation,
    required this.loadingUnitID,
    required this.loadingOperator,
    required this.material,
    required this.subGrade,
    required this.dumperID,
    required this.dumperOperator,
    required this.loadingStartTime,
    required this.loadingEndTime,
    required this.destination,
  });

  TaskModel copyWith({
    String? pitID,
    String? pitBenchLocation,
    String? loadingUnitID,
    String? loadingOperator,
    String? material,
    String? subGrade,
    String? dumperID,
    String? dumperOperator,
    String? loadingStartTime,
    String? loadingEndTime,
    String? destination,
  }) {
    return TaskModel(
      pitID: pitID ?? this.pitID,
      pitBenchLocation: pitBenchLocation ?? this.pitBenchLocation,
      loadingUnitID: loadingUnitID ?? this.loadingUnitID,
      loadingOperator: loadingOperator ?? this.loadingOperator,
      material: material ?? this.material,
      subGrade: subGrade == 'null' ? null : subGrade ?? this.subGrade ,
      dumperID: dumperID ?? this.dumperID,
      dumperOperator: dumperOperator ?? this.dumperOperator,
      loadingStartTime: loadingStartTime ?? this.loadingStartTime,
      loadingEndTime: loadingEndTime ?? this.loadingEndTime,
      destination: destination ?? this.destination,
    );
  }
}
