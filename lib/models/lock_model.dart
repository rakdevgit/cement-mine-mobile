class LockModel {
  bool pitisFixed;
  bool pitBenchLocationisFixed;
  bool loadingUnitisFixed;
  bool loadingOperatorisFixed;
  LockModel({
    required this.pitisFixed,
    required this.pitBenchLocationisFixed,
    required this.loadingUnitisFixed,
    required this.loadingOperatorisFixed,
  });

  LockModel copyWith({
    bool? pitisFixed,
    bool? pitBenchLocationisFixed,
    bool? loadingUnitisFixed,
    bool? loadingOperatorisFixed,
  }) {
    return LockModel(
      pitisFixed: pitisFixed ?? this.pitisFixed,
      pitBenchLocationisFixed:
          pitBenchLocationisFixed ?? this.pitBenchLocationisFixed,
      loadingUnitisFixed: loadingUnitisFixed ?? this.loadingUnitisFixed,
      loadingOperatorisFixed:
          loadingOperatorisFixed ?? this.loadingOperatorisFixed,
    );
  }
}
