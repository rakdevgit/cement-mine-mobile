// To parse this JSON data, do
//
//     final getAllDumpersListModel = getAllDumpersListModelFromJson(jsonString);

import 'dart:convert';

GetAllDumpersListModel getAllDumpersListModelFromJson(String str) =>
    GetAllDumpersListModel.fromJson(json.decode(str));

String getAllDumpersListModelToJson(GetAllDumpersListModel data) =>
    json.encode(data.toJson());

class GetAllDumpersListModel {
  List<DumperList>? dumpers;
  String? message;

  GetAllDumpersListModel({
    this.dumpers,
    this.message,
  });

  factory GetAllDumpersListModel.fromJson(Map<String, dynamic> json) =>
      GetAllDumpersListModel(
        dumpers: json["dumpers"] == null
            ? []
            : List<DumperList>.from(
                json["dumpers"]!.map((x) => DumperList.fromJson(x))),
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "dumpers": dumpers == null
            ? []
            : List<dynamic>.from(dumpers!.map((x) => x.toJson())),
        "message": message,
      };
}

class DumperList {
  String? id;
  String? dumperNumber;
  String? dumperCapacity;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  DumperList({
    this.id,
    this.dumperNumber,
    this.dumperCapacity,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory DumperList.fromJson(Map<String, dynamic> json) => DumperList(
        id: json["_id"],
        dumperNumber: json["dumperNumber"],
        dumperCapacity: json["dumperCapacity"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "dumperNumber": dumperNumber,
        "dumperCapacity": dumperCapacity,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}
