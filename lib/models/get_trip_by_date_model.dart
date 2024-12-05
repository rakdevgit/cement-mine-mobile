// To parse this JSON data, do
//
//     final getTripsByDateModel = getTripsByDateModelFromJson(jsonString);

import 'dart:convert';

GetTripsByDateModel getTripsByDateModelFromJson(String str) =>
    GetTripsByDateModel.fromJson(json.decode(str));

String getTripsByDateModelToJson(GetTripsByDateModel data) =>
    json.encode(data.toJson());

class GetTripsByDateModel {
  List<GetTripByDateModelData>? data;
  String? message;

  GetTripsByDateModel({
    this.data,
    this.message,
  });

  factory GetTripsByDateModel.fromJson(Map<String, dynamic> json) =>
      GetTripsByDateModel(
        data: json["data"] == null
            ? []
            : List<GetTripByDateModelData>.from(
                json["data"]!.map((x) => GetTripByDateModelData.fromJson(x))),
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
        "message": message,
      };
}

class GetTripByDateModelData {
  String? id;
  Pit? pit;
  String? section;
  Bench? bench;
  Loading? loading;
  String? material;
  String? moistureContent;
  Dumper? dumper;
  Operator? loadingOperator;
  Operator? dumperOperator;
  String? subGrade;
  String? loadingStartTime;
  String? tripStatus;
  String? feedback;
  String? corporation;
  bool? status;
  String? createdBy;
  String? weight;
  bool? isWeightDone;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;
  String? loadingEndTime;
  Destination? destination;
  String? weightUpdatedBy;

  GetTripByDateModelData({
    this.id,
    this.pit,
    this.section,
    this.bench,
    this.loading,
    this.material,
    this.moistureContent,
    this.dumper,
    this.loadingOperator,
    this.dumperOperator,
    this.subGrade,
    this.loadingStartTime,
    this.tripStatus,
    this.feedback,
    this.corporation,
    this.status,
    this.createdBy,
    this.weight,
    this.isWeightDone,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.loadingEndTime,
    this.destination,
    this.weightUpdatedBy,
  });

  factory GetTripByDateModelData.fromJson(Map<String, dynamic> json) =>
      GetTripByDateModelData(
        id: json["_id"],
        pit: json["pit"] == null ? null : Pit.fromJson(json["pit"]),
        section: json["section"],
        bench: json["bench"] == null ? null : Bench.fromJson(json["bench"]),
        loading:
            json["loading"] == null ? null : Loading.fromJson(json["loading"]),
        material: json["material"],
        moistureContent: json["moistureContent"],
        dumper: json["dumper"] == null ? null : Dumper.fromJson(json["dumper"]),
        loadingOperator: json["loadingOperator"] == null
            ? null
            : Operator.fromJson(json["loadingOperator"]),
        dumperOperator: json["dumperOperator"] == null
            ? null
            : Operator.fromJson(json["dumperOperator"]),
        subGrade: json["subGrade"],
        loadingStartTime: json["loadingStartTime"],
        tripStatus: json["tripStatus"],
        feedback: json["feedback"],
        corporation: json["corporation"],
        status: json["status"],
        createdBy: json["createdBy"],
        weight: json["weight"],
        isWeightDone: json["isWeightDone"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        loadingEndTime: json["loadingEndTime"],
        destination: json["destination"] == null
            ? null
            : Destination.fromJson(json["destination"]),
        weightUpdatedBy: json["weightUpdatedBy"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "pit": pit?.toJson(),
        "section": section,
        "bench": bench?.toJson(),
        "loading": loading?.toJson(),
        "material": material,
        "moistureContent": moistureContent,
        "dumper": dumper?.toJson(),
        "loadingOperator": loadingOperator?.toJson(),
        "dumperOperator": dumperOperator?.toJson(),
        "subGrade": subGrade,
        "loadingStartTime": loadingStartTime,
        "tripStatus": tripStatus,
        "feedback": feedback,
        "corporation": corporation,
        "status": status,
        "createdBy": createdBy,
        "weight": weight,
        "isWeightDone": isWeightDone,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "loadingEndTime": loadingEndTime,
        "destination": destination?.toJson(),
        "weightUpdatedBy": weightUpdatedBy,
      };
}

class Bench {
  String? id;
  String? benchName;
  String? benchLocation;

  Bench({
    this.id,
    this.benchName,
    this.benchLocation,
  });

  factory Bench.fromJson(Map<String, dynamic> json) => Bench(
        id: json["_id"],
        benchName: json["benchName"],
        benchLocation: json["benchLocation"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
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
  String? pitName;

  Pit({
    this.id,
    this.pitName,
  });

  factory Pit.fromJson(Map<String, dynamic> json) => Pit(
        id: json["_id"],
        pitName: json["pitName"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "pitName": pitName,
      };
}
