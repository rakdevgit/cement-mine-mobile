// To parse this JSON data, do
//
//     final getCompletedFeedingTripByDate = getCompletedFeedingTripByDateFromJson(jsonString);

import 'dart:convert';

GetCompletedFeedingTripByDate getCompletedFeedingTripByDateFromJson(
        String str) =>
    GetCompletedFeedingTripByDate.fromJson(json.decode(str));

String getCompletedFeedingTripByDateToJson(
        GetCompletedFeedingTripByDate data) =>
    json.encode(data.toJson());

class GetCompletedFeedingTripByDate {
  List<CompletedFeedingTripData>? data;
  String? message;

  GetCompletedFeedingTripByDate({
    this.data,
    this.message,
  });

  factory GetCompletedFeedingTripByDate.fromJson(Map<String, dynamic> json) =>
      GetCompletedFeedingTripByDate(
        data: json["data"] == null
            ? []
            : List<CompletedFeedingTripData>.from(
                json["data"]!.map((x) => CompletedFeedingTripData.fromJson(x))),
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
        "message": message,
      };
}

class CompletedFeedingTripData {
  String? id;
  Loading? loading;
  PlantId? plantId;
  Stockpile? stockpile;
  Operator? loadingOperator;
  String? loadingStartTime;
  Operator? dumperOperator;
  Dumper? dumper;
  String? minerals;
  String? tripStatus;
  String? createdBy;
  String? weight;
  String? corporation;
  bool? status;
  String? createdAt;
  String? updatedAt;
  int? v;
  String? loadingEndTime;

  CompletedFeedingTripData({
    this.id,
    this.loading,
    this.plantId,
    this.stockpile,
    this.loadingOperator,
    this.loadingStartTime,
    this.dumperOperator,
    this.dumper,
    this.minerals,
    this.tripStatus,
    this.createdBy,
    this.weight,
    this.corporation,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.loadingEndTime,
  });

  factory CompletedFeedingTripData.fromJson(Map<String, dynamic> json) =>
      CompletedFeedingTripData(
        id: json["_id"],
        loading:
            json["loading"] == null ? null : Loading.fromJson(json["loading"]),
        plantId:
            json["plantId"] == null ? null : PlantId.fromJson(json["plantId"]),
        stockpile: json["stockpile"] == null
            ? null
            : Stockpile.fromJson(json["stockpile"]),
        loadingOperator: json["loadingOperator"] == null
            ? null
            : Operator.fromJson(json["loadingOperator"]),
        loadingStartTime: json["loadingStartTime"],
        dumperOperator: json["dumperOperator"] == null
            ? null
            : Operator.fromJson(json["dumperOperator"]),
        dumper: json["dumper"] == null ? null : Dumper.fromJson(json["dumper"]),
        minerals: json["minerals"],
        tripStatus: json["tripStatus"],
        createdBy: json["createdBy"],
        weight: json["weight"],
        corporation: json["corporation"],
        status: json["status"],
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
        v: json["__v"],
        loadingEndTime: json["loadingEndTime"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "loading": loading?.toJson(),
        "plantId": plantId?.toJson(),
        "stockpile": stockpile?.toJson(),
        "loadingOperator": loadingOperator?.toJson(),
        "loadingStartTime": loadingStartTime,
        "dumperOperator": dumperOperator?.toJson(),
        "dumper": dumper?.toJson(),
        "minerals": minerals,
        "tripStatus": tripStatus,
        "createdBy": createdBy,
        "weight": weight,
        "corporation": corporation,
        "status": status,
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "__v": v,
        "loadingEndTime": loadingEndTime,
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

class PlantId {
  String? id;
  String? plantName;

  PlantId({
    this.id,
    this.plantName,
  });

  factory PlantId.fromJson(Map<String, dynamic> json) => PlantId(
        id: json["_id"],
        plantName: json["plantName"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "plantName": plantName,
      };
}

class Stockpile {
  String? id;
  String? stockpileName;

  Stockpile({
    this.id,
    this.stockpileName,
  });

  factory Stockpile.fromJson(Map<String, dynamic> json) => Stockpile(
        id: json["_id"],
        stockpileName: json["StockpileName"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "StockpileName": stockpileName,
      };
}
