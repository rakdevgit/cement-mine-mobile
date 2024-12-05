// To parse this JSON data, do
//
//     final addWeighbridgeData = addWeighbridgeDataFromJson(jsonString);

import 'dart:convert';

AddWeighbridgeData addWeighbridgeDataFromJson(String str) =>
    AddWeighbridgeData.fromJson(json.decode(str));

String addWeighbridgeDataToJson(AddWeighbridgeData data) =>
    json.encode(data.toJson());

class AddWeighbridgeData {
  WeighbridgeData? weighbridgeData;
  String? message;

  AddWeighbridgeData({
    this.weighbridgeData,
    this.message,
  });

  factory AddWeighbridgeData.fromJson(Map<String, dynamic> json) =>
      AddWeighbridgeData(
        weighbridgeData: json["weighbridgeData"] == null
            ? null
            : WeighbridgeData.fromJson(json["weighbridgeData"]),
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "weighbridgeData": weighbridgeData?.toJson(),
        "message": message,
      };
}

class WeighbridgeData {
  String? dumper;
  String? dumperOperator;
  String? weight;
  String? mine;
  String? loading;
  String? loadingOperator;
  String? material;
  String? destination;
  String? id;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  WeighbridgeData({
    this.dumper,
    this.dumperOperator,
    this.weight,
    this.mine,
    this.loading,
    this.loadingOperator,
    this.material,
    this.destination,
    this.id,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory WeighbridgeData.fromJson(Map<String, dynamic> json) =>
      WeighbridgeData(
        dumper: json["dumper"],
        dumperOperator: json["dumperOperator"],
        weight: json["weight"],
        mine: json["mine"],
        loading: json["loading"],
        loadingOperator: json["loadingOperator"],
        material: json["material"],
        destination: json["destination"],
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
        "dumper": dumper,
        "dumperOperator": dumperOperator,
        "weight": weight,
        "mine": mine,
        "loading": loading,
        "loadingOperator": loadingOperator,
        "material": material,
        "destination": destination,
        "_id": id,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}
