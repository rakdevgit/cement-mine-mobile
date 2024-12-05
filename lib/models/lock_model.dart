class LockModel {
  bool pitisFixed;
  bool pitBenchLocationisFixed;
  bool loadingUnitisFixed;
  bool loadingOperatorisFixed;
  bool plantIdFixed;
  bool stockpile;
  bool minerals;
  bool dumper;
  bool pitId;
  bool shift;
  bool sectionFixed;
  bool plant;
  bool moistureContent;

  LockModel({
    required this.pitisFixed,
    required this.pitBenchLocationisFixed,
    required this.loadingUnitisFixed,
    required this.loadingOperatorisFixed,
    required this.plantIdFixed,
    required this.stockpile,
    required this.minerals,
    required this.dumper,
    required this.pitId,
    required this.shift,
    required this.sectionFixed,
    required this.plant,
    required this.moistureContent,
  });

  LockModel copyWith({
    bool? pitisFixed,
    bool? pitBenchLocationisFixed,
    bool? loadingUnitisFixed,
    bool? loadingOperatorisFixed,
    bool? plantIdFixed,
    bool? stockpile,
    bool? minerals,
    bool? dumper,
    bool? pitId,
    bool? shift,
    bool? sectionFixed,
    bool? plant,
    bool? moistureContent,
  }) {
    return LockModel(
      pitisFixed: pitisFixed ?? this.pitisFixed,
      pitBenchLocationisFixed:
          pitBenchLocationisFixed ?? this.pitBenchLocationisFixed,
      loadingUnitisFixed: loadingUnitisFixed ?? this.loadingUnitisFixed,
      loadingOperatorisFixed:
          loadingOperatorisFixed ?? this.loadingOperatorisFixed,
      plantIdFixed: plantIdFixed ?? this.plantIdFixed,
      stockpile: stockpile ?? this.stockpile,
      minerals: minerals ?? this.minerals,
      dumper: dumper ?? this.dumper,
      pitId: pitId ?? this.pitId,
      shift: shift ?? this.shift,
      plant: plant ?? this.plant,
      sectionFixed: sectionFixed ?? this.sectionFixed,
      moistureContent: moistureContent ?? this.moistureContent,
    );
  }
}
