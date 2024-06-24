import 'dart:convert';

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

  factory InitialFormModel.fromJson(Map<String, dynamic> json) =>
      InitialFormModel(
        message: json["message"],
        data: json["data"] == null
            ? null
            : InitialFormData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "data": data?.toJson(),
      };
}

class InitialFormData {
  List<Pit>? pits;
  List<Bench>? bench;
  List<Loading>? loading;
  List<Operator>? loadingOperator;
  List<String>? material;
  List<String>? subGrade;
  List<Dumper>? dumper;
  List<Operator>? dumperOperator;
  List<Destination>? destinationStockpile;
  List<Destination>? destinationWaste;

  InitialFormData({
    this.pits,
    this.bench,
    this.loading,
    this.loadingOperator,
    this.material,
    this.subGrade,
    this.dumper,
    this.dumperOperator,
    this.destinationStockpile,
    this.destinationWaste,
  });

  factory InitialFormData.fromJson(Map<String, dynamic> json) =>
      InitialFormData(
        pits: json["pits"] == null
            ? []
            : List<Pit>.from(json["pits"]!.map((x) => Pit.fromJson(x))),
        bench: json["bench"] == null
            ? []
            : List<Bench>.from(json["bench"]!.map((x) => Bench.fromJson(x))),
        loading: json["loading"] == null
            ? []
            : List<Loading>.from(
                json["loading"]!.map((x) => Loading.fromJson(x))),
        loadingOperator: json["loadingOperator"] == null
            ? []
            : List<Operator>.from(
                json["loadingOperator"]!.map((x) => Operator.fromJson(x))),
        material: json["material"] == null
            ? []
            : List<String>.from(json["material"]!.map((x) => x)),
        subGrade: json["subGrade"] == null
            ? []
            : List<String>.from(json["subGrade"]!.map((x) => x)),
        dumper: json["dumper"] == null
            ? []
            : List<Dumper>.from(json["dumper"]!.map((x) => Dumper.fromJson(x))),
        dumperOperator: json["dumperOperator"] == null
            ? []
            : List<Operator>.from(
                json["dumperOperator"]!.map((x) => Operator.fromJson(x))),
        destinationStockpile: json["destinationStockpile"] == null
            ? []
            : List<Destination>.from(json["destinationStockpile"]!
                .map((x) => Destination.fromJson(x))),
        destinationWaste: json["destinationWaste"] == null
            ? []
            : List<Destination>.from(
                json["destinationWaste"]!.map((x) => Destination.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "pits": pits == null
            ? []
            : List<dynamic>.from(pits!.map((x) => x.toJson())),
        "bench": bench == null
            ? []
            : List<dynamic>.from(bench!.map((x) => x.toJson())),
        "loading": loading == null
            ? []
            : List<dynamic>.from(loading!.map((x) => x.toJson())),
        "loadingOperator": loadingOperator == null
            ? []
            : List<dynamic>.from(loadingOperator!.map((x) => x.toJson())),
        "material":
            material == null ? [] : List<dynamic>.from(material!.map((x) => x)),
        "subGrade":
            subGrade == null ? [] : List<dynamic>.from(subGrade!.map((x) => x)),
        "dumper": dumper == null
            ? []
            : List<dynamic>.from(dumper!.map((x) => x.toJson())),
        "dumperOperator": dumperOperator == null
            ? []
            : List<dynamic>.from(dumperOperator!.map((x) => x.toJson())),
        "destinationStockpile": destinationStockpile == null
            ? []
            : List<dynamic>.from(destinationStockpile!.map((x) => x.toJson())),
        "destinationWaste": destinationWaste == null
            ? []
            : List<dynamic>.from(destinationWaste!.map((x) => x.toJson())),
      };
}

class Bench {
  String? id;
  String? pit;
  String? benchName;
  String? benchLocation;

  Bench({
    this.id,
    this.pit,
    this.benchName,
    this.benchLocation,
  });

  factory Bench.fromJson(Map<String, dynamic> json) => Bench(
        id: json["_id"],
        pit: json["pit"],
        benchName: json["benchName"],
        benchLocation: json["benchLocation"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "pit": pit,
        "benchName": benchName,
        "benchLocation": benchLocation,
      };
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

  factory Destination.fromJson(Map<String, dynamic> json) => Destination(
        id: json["_id"],
        destinationName: json["destinationName"],
        destinationLocation: json["destinationLocation"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "destinationName": destinationName,
        "destinationLocation": destinationLocation,
      };
}

class Dumper {
  String? id;
  String? dumperNumber;

  Dumper({
    this.id,
    this.dumperNumber,
  });

  factory Dumper.fromJson(Map<String, dynamic> json) => Dumper(
        id: json["_id"],
        dumperNumber: json["dumperNumber"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "dumperNumber": dumperNumber,
      };
}

class Operator {
  String? id;
  String? operatorName;

  Operator({
    this.id,
    this.operatorName,
  });

  factory Operator.fromJson(Map<String, dynamic> json) => Operator(
        id: json["_id"],
        operatorName: json["operatorName"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "operatorName": operatorName,
      };
}

class Loading {
  String? id;
  String? unitId;

  Loading({
    this.id,
    this.unitId,
  });

  factory Loading.fromJson(Map<String, dynamic> json) => Loading(
        id: json["_id"],
        unitId: json["unitId"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "unitId": unitId,
      };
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

  factory Pit.fromJson(Map<String, dynamic> json) => Pit(
        id: json["_id"],
        pitCode: json["pitCode"],
        pitName: json["pitName"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "pitCode": pitCode,
        "pitName": pitName,
      };
}
