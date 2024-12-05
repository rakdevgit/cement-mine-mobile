// To parse this JSON data, do
//
//     final getStartFeedingTrip = getStartFeedingTripFromJson(jsonString);

import 'dart:convert';

GetStartFeedingTrip getStartFeedingTripFromJson(String str) =>
    GetStartFeedingTrip.fromJson(json.decode(str));

String getStartFeedingTripToJson(GetStartFeedingTrip data) =>
    json.encode(data.toJson());

class GetStartFeedingTrip {
  String? message;
  Data? data;

  GetStartFeedingTrip({
    this.message,
    this.data,
  }); 

  factory GetStartFeedingTrip.fromJson(Map<String, dynamic> json) =>
      GetStartFeedingTrip(
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "data": data?.toJson(),
      };
}

class Data {
  String? loading;
  String? plantId;
  String? stockpile;
  String? loadingOperator;
  String? loadingStartTime;
  String? dumperOperator;
  String? dumper;
  String? minerals;
  String? tripStatus;
  String? createdBy;
  String? weight;
  bool? status;
  String? id;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  Data({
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
    this.status,
    this.id,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        loading: json["loading"],
        plantId: json["plantId"],
        stockpile: json["stockpile"],
        loadingOperator: json["loadingOperator"],
        loadingStartTime: json["loadingStartTime"],
        dumperOperator: json["dumperOperator"],
        dumper: json["dumper"],
        minerals: json["minerals"],
        tripStatus: json["tripStatus"],
        createdBy: json["createdBy"],
        weight: json["weight"],
        status: json["status"],
        id: json["_id"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "loading": loading,
        "plantId": plantId,
        "stockpile": stockpile,
        "loadingOperator": loadingOperator,
        "loadingStartTime": loadingStartTime,
        "dumperOperator": dumperOperator,
        "dumper": dumper,
        "minerals": minerals,
        "tripStatus": tripStatus,
        "createdBy": createdBy,
        "weight": weight,
        "status": status,
        "_id": id,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}
