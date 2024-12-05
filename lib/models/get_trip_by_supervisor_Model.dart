// To parse this JSON data, do
//
//     final getTripBySupervisorModel = getTripBySupervisorModelFromJson(jsonString);

import 'dart:convert';

GetTripBySupervisorModel getTripBySupervisorModelFromJson(String str) =>
    GetTripBySupervisorModel.fromJson(json.decode(str));

String getTripBySupervisorModelToJson(GetTripBySupervisorModel data) =>
    json.encode(data.toJson());

class GetTripBySupervisorModel {
  String? message;
  List<TripBySupervisorData>? data;

  GetTripBySupervisorModel({
    this.message,
    this.data,
  });

  factory GetTripBySupervisorModel.fromJson(Map<String, dynamic> json) =>
      GetTripBySupervisorModel(
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<TripBySupervisorData>.from(
                json["data"]!.map((x) => TripBySupervisorData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class TripBySupervisorData {
  String? id;
  Pit? pit;
  Bench? bench;
  Loading? loading;
  String? material;
  Dumper? dumper;
  Operator? loadingOperator;
  Operator? dumperOperator;
  String? loadingStartTime;
  String? tripStatus;
  String? feedback;
  String? corporation;
  bool? status;
  CreatedBy? createdBy;
  String? weight;
  bool? isWeightDone;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;
  String? loadingEndTime;
  Destination? destination;
  String? weightUpdatedBy;

  TripBySupervisorData({
    this.id,
    this.pit,
    this.bench,
    this.loading,
    this.material,
    this.dumper,
    this.loadingOperator,
    this.dumperOperator,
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

  factory TripBySupervisorData.fromJson(Map<String, dynamic> json) =>
      TripBySupervisorData(
        id: json["_id"],
        pit: json["pit"] == null ? null : Pit.fromJson(json["pit"]),
        bench: json["bench"] == null ? null : Bench.fromJson(json["bench"]),
        loading:
            json["loading"] == null ? null : Loading.fromJson(json["loading"]),
        material: json["material"],
        dumper: json["dumper"] == null ? null : Dumper.fromJson(json["dumper"]),
        loadingOperator: json["loadingOperator"] == null
            ? null
            : Operator.fromJson(json["loadingOperator"]),
        dumperOperator: json["dumperOperator"] == null
            ? null
            : Operator.fromJson(json["dumperOperator"]),
        loadingStartTime: json["loadingStartTime"],
        tripStatus: json["tripStatus"],
        feedback: json["feedback"],
        corporation: json["corporation"],
        status: json["status"],
        createdBy: json["createdBy"] == null
            ? null
            : CreatedBy.fromJson(json["createdBy"]),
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
        "bench": bench?.toJson(),
        "loading": loading?.toJson(),
        "material": material,
        "dumper": dumper?.toJson(),
        "loadingOperator": loadingOperator?.toJson(),
        "dumperOperator": dumperOperator?.toJson(),
        "loadingStartTime": loadingStartTime,
        "tripStatus": tripStatus,
        "feedback": feedback,
        "corporation": corporation,
        "status": status,
        "createdBy": createdBy?.toJson(),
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

class CreatedBy {
  String? id;
  String? fullname;

  CreatedBy({
    this.id,
    this.fullname,
  });

  factory CreatedBy.fromJson(Map<String, dynamic> json) => CreatedBy(
        id: json["_id"],
        fullname: json["fullname"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "fullname": fullname,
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
