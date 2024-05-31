class LockModel {
  bool pitIDisFixed;
  bool pitBenchLocationisFixed;
  bool loadingUnitIDisFixed;
  bool loadingOperatorisFixed;
  LockModel({
    required this.pitIDisFixed,
    required this.pitBenchLocationisFixed,
    required this.loadingUnitIDisFixed,
    required this.loadingOperatorisFixed,
  });

  LockModel copyWith({
    bool? pitIDisFixed,
    bool? pitBenchLocationisFixed,
    bool? loadingUnitIDisFixed,
    bool? loadingOperatorisFixed,
  }) {
    return LockModel(
      pitIDisFixed: pitIDisFixed ?? this.pitIDisFixed,
      pitBenchLocationisFixed:
          pitBenchLocationisFixed ?? this.pitBenchLocationisFixed,
      loadingUnitIDisFixed: loadingUnitIDisFixed ?? this.loadingUnitIDisFixed,
      loadingOperatorisFixed:
          loadingOperatorisFixed ?? this.loadingOperatorisFixed,
    );
  }
}
