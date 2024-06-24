import 'dart:convert';

import 'package:flutter/foundation.dart';

InitialFormModel initialFormModelFromJson(String str) =>
    InitialFormModel.fromJson(json.decode(str));

String initialFormModelToJson(InitialFormModel data) =>
    json.encode(data.toJson());

class InitialFormModel {
  String? message;
  InitialFormData? data;

  InitialFormModel({
    this.message,
    this.data,
  });

  InitialFormModel copyWith({
    String? message,
    InitialFormData? data,
  }) {
    return InitialFormModel(
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'message': message,
      'data': data?.toMap(),
    };
  }

  factory InitialFormModel.fromMap(Map<String, dynamic> map) {
    return InitialFormModel(
      message: map['message'] != null ? map['message'] as String : null,
      data: map['data'] != null
          ? InitialFormData.fromMap(map['data'] as Map<String, dynamic>)
          : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory InitialFormModel.fromJson(String source) =>
      InitialFormModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'InitialFormModel(message: $message, data: $data)';

  @override
  bool operator ==(covariant InitialFormModel other) {
    if (identical(this, other)) return true;

    return other.message == message && other.data == data;
  }

  @override
  int get hashCode => message.hashCode ^ data.hashCode;
}

class InitialFormData {
  List<Pit>? pits;
  List<Loading>? loading;
  List<Operator>? loadingOperator;
  List<String>? material;
  List<Dumper>? dumper;
  List<Operator>? dumperOperator;
  List<Destination>? destinationStockpile;
  List<Destination>? destinationWaste;

  InitialFormData({
    this.pits,
    this.loading,
    this.loadingOperator,
    this.material,
    this.dumper,
    this.dumperOperator,
    this.destinationStockpile,
    this.destinationWaste,
  });

  InitialFormData copyWith({
    List<Pit>? pits,
    List<Loading>? loading,
    List<Operator>? loadingOperator,
    List<String>? material,
    List<Dumper>? dumper,
    List<Operator>? dumperOperator,
    List<Destination>? destinationStockpile,
    List<Destination>? destinationWaste,
  }) {
    return InitialFormData(
      pits: pits ?? this.pits,
      loading: loading ?? this.loading,
      loadingOperator: loadingOperator ?? this.loadingOperator,
      material: material ?? this.material,
      dumper: dumper ?? this.dumper,
      dumperOperator: dumperOperator ?? this.dumperOperator,
      destinationStockpile: destinationStockpile ?? this.destinationStockpile,
      destinationWaste: destinationWaste ?? this.destinationWaste,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pits': pits?.map((x) => x.toMap()).toList(),
      'loading': loading?.map((x) => x.toMap()).toList(),
      'loadingOperator': loadingOperator?.map((x) => x.toMap()).toList(),
      'material': material,
      'dumper': dumper?.map((x) => x.toMap()).toList(),
      'dumperOperator': dumperOperator?.map((x) => x.toMap()).toList(),
      'destinationStockpile':
          destinationStockpile?.map((x) => x.toMap()).toList(),
      'destinationWaste': destinationWaste?.map((x) => x.toMap()).toList(),
    };
  }

  factory InitialFormData.fromMap(Map<String, dynamic> map) {
    return InitialFormData(
      pits: map['pits'] != null
          ? List<Pit>.from(
              (map['pits'] as List<int>).map<Pit?>(
                (x) => Pit.fromMap(x as Map<String, dynamic>),
              ),
            )
          : null,
      loading: map['loading'] != null
          ? List<Loading>.from(
              (map['loading'] as List<int>).map<Loading?>(
                (x) => Loading.fromMap(x as Map<String, dynamic>),
              ),
            )
          : null,
      loadingOperator: map['loadingOperator'] != null
          ? List<Operator>.from(
              (map['loadingOperator'] as List<int>).map<Operator?>(
                (x) => Operator.fromMap(x as Map<String, dynamic>),
              ),
            )
          : null,
      material: map['material'] != null
          ? List<String>.from((map['material'] as List<String>))
          : null,
      dumper: map['dumper'] != null
          ? List<Dumper>.from(
              (map['dumper'] as List<int>).map<Dumper?>(
                (x) => Dumper.fromMap(x as Map<String, dynamic>),
              ),
            )
          : null,
      dumperOperator: map['dumperOperator'] != null
          ? List<Operator>.from(
              (map['dumperOperator'] as List<int>).map<Operator?>(
                (x) => Operator.fromMap(x as Map<String, dynamic>),
              ),
            )
          : null,
      destinationStockpile: map['destinationStockpile'] != null
          ? List<Destination>.from(
              (map['destinationStockpile'] as List<int>).map<Destination?>(
                (x) => Destination.fromMap(x as Map<String, dynamic>),
              ),
            )
          : null,
      destinationWaste: map['destinationWaste'] != null
          ? List<Destination>.from(
              (map['destinationWaste'] as List<int>).map<Destination?>(
                (x) => Destination.fromMap(x as Map<String, dynamic>),
              ),
            )
          : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory InitialFormData.fromJson(String source) =>
      InitialFormData.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'InitialFormData(pits: $pits, loading: $loading, loadingOperator: $loadingOperator, material: $material, dumper: $dumper, dumperOperator: $dumperOperator, destinationStockpile: $destinationStockpile, destinationWaste: $destinationWaste)';
  }

  @override
  bool operator ==(covariant InitialFormData other) {
    if (identical(this, other)) return true;

    return listEquals(other.pits, pits) &&
        listEquals(other.loading, loading) &&
        listEquals(other.loadingOperator, loadingOperator) &&
        listEquals(other.material, material) &&
        listEquals(other.dumper, dumper) &&
        listEquals(other.dumperOperator, dumperOperator) &&
        listEquals(other.destinationStockpile, destinationStockpile) &&
        listEquals(other.destinationWaste, destinationWaste);
  }

  @override
  int get hashCode {
    return pits.hashCode ^
        loading.hashCode ^
        loadingOperator.hashCode ^
        material.hashCode ^
        dumper.hashCode ^
        dumperOperator.hashCode ^
        destinationStockpile.hashCode ^
        destinationWaste.hashCode;
  }
}

class Destination {
  String? id;
  String? destinationName;
  String? destinationLocation;

  Destination({
    this.id,
    this.destinationName,
    this.destinationLocation,
  });

  Destination copyWith({
    String? id,
    String? destinationName,
    String? destinationLocation,
  }) {
    return Destination(
      id: id ?? this.id,
      destinationName: destinationName ?? this.destinationName,
      destinationLocation: destinationLocation ?? this.destinationLocation,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'destinationName': destinationName,
      'destinationLocation': destinationLocation,
    };
  }

  factory Destination.fromMap(Map<String, dynamic> map) {
    return Destination(
      id: map['id'] != null ? map['id'] as String : null,
      destinationName: map['destinationName'] != null
          ? map['destinationName'] as String
          : null,
      destinationLocation: map['destinationLocation'] != null
          ? map['destinationLocation'] as String
          : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory Destination.fromJson(String source) =>
      Destination.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() =>
      'Destination(id: $id, destinationName: $destinationName, destinationLocation: $destinationLocation)';

  @override
  bool operator ==(covariant Destination other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.destinationName == destinationName &&
        other.destinationLocation == destinationLocation;
  }

  @override
  int get hashCode =>
      id.hashCode ^ destinationName.hashCode ^ destinationLocation.hashCode;
}

class Dumper {
  String? id;
  String? dumperNumber;

  Dumper({
    this.id,
    this.dumperNumber,
  });

  Dumper copyWith({
    String? id,
    String? dumperNumber,
  }) {
    return Dumper(
      id: id ?? this.id,
      dumperNumber: dumperNumber ?? this.dumperNumber,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'dumperNumber': dumperNumber,
    };
  }

  factory Dumper.fromMap(Map<String, dynamic> map) {
    return Dumper(
      id: map['id'] != null ? map['id'] as String : null,
      dumperNumber:
          map['dumperNumber'] != null ? map['dumperNumber'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory Dumper.fromJson(String source) =>
      Dumper.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'Dumper(id: $id, dumperNumber: $dumperNumber)';

  @override
  bool operator ==(covariant Dumper other) {
    if (identical(this, other)) return true;

    return other.id == id && other.dumperNumber == dumperNumber;
  }

  @override
  int get hashCode => id.hashCode ^ dumperNumber.hashCode;
}

class Operator {
  String? id;
  String? operatorName;

  Operator({
    this.id,
    this.operatorName,
  });

  Operator copyWith({
    String? id,
    String? operatorName,
  }) {
    return Operator(
      id: id ?? this.id,
      operatorName: operatorName ?? this.operatorName,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'operatorName': operatorName,
    };
  }

  factory Operator.fromMap(Map<String, dynamic> map) {
    return Operator(
      id: map['id'] != null ? map['id'] as String : null,
      operatorName:
          map['operatorName'] != null ? map['operatorName'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory Operator.fromJson(String source) =>
      Operator.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'Operator(id: $id, operatorName: $operatorName)';

  @override
  bool operator ==(covariant Operator other) {
    if (identical(this, other)) return true;

    return other.id == id && other.operatorName == operatorName;
  }

  @override
  int get hashCode => id.hashCode ^ operatorName.hashCode;
}

class Loading {
  String? id;
  String? unitId;

  Loading({
    this.id,
    this.unitId,
  });

  Loading copyWith({
    String? id,
    String? unitId,
  }) {
    return Loading(
      id: id ?? this.id,
      unitId: unitId ?? this.unitId,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'unitId': unitId,
    };
  }

  factory Loading.fromMap(Map<String, dynamic> map) {
    return Loading(
      id: map['id'] != null ? map['id'] as String : null,
      unitId: map['unitId'] != null ? map['unitId'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory Loading.fromJson(String source) =>
      Loading.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'Loading(id: $id, unitId: $unitId)';

  @override
  bool operator ==(covariant Loading other) {
    if (identical(this, other)) return true;

    return other.id == id && other.unitId == unitId;
  }

  @override
  int get hashCode => id.hashCode ^ unitId.hashCode;
}

class Pit {
  String? id;
  String? pitCode;
  String? pitName;

  Pit({
    this.id,
    this.pitCode,
    this.pitName,
  });

  Pit copyWith({
    String? id,
    String? pitCode,
    String? pitName,
  }) {
    return Pit(
      id: id ?? this.id,
      pitCode: pitCode ?? this.pitCode,
      pitName: pitName ?? this.pitName,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'pitCode': pitCode,
      'pitName': pitName,
    };
  }

  factory Pit.fromMap(Map<String, dynamic> map) {
    return Pit(
      id: map['id'] != null ? map['id'] as String : null,
      pitCode: map['pitCode'] != null ? map['pitCode'] as String : null,
      pitName: map['pitName'] != null ? map['pitName'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory Pit.fromJson(String source) =>
      Pit.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'Pit(id: $id, pitCode: $pitCode, pitName: $pitName)';

  @override
  bool operator ==(covariant Pit other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.pitCode == pitCode &&
        other.pitName == pitName;
  }

  @override
  int get hashCode => id.hashCode ^ pitCode.hashCode ^ pitName.hashCode;
}
