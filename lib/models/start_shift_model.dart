// To parse this JSON data, do
//
//     final startShiftModel = startShiftModelFromJson(jsonString);

import 'dart:convert';

StartShiftModel startShiftModelFromJson(String str) =>
    StartShiftModel.fromJson(json.decode(str));

String startShiftModelToJson(StartShiftModel data) =>
    json.encode(data.toJson());

class StartShiftModel {
  String? message;
  Data? data;

  StartShiftModel({
    this.message,
    this.data,
  });

  factory StartShiftModel.fromJson(Map<String, dynamic> json) =>
      StartShiftModel(
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "data": data?.toJson(),
      };
}

class Data {
  dynamic section;
  dynamic hourMeterStart;
  dynamic hourMeterEnd;
  dynamic loadingLat;
  dynamic loadingLong;
  dynamic machineStart;
  dynamic machineEnd;
  String? createdBy;
  dynamic updatedBy;
  String? corporation;
  bool? status;
  String? id;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  Data({
    this.section,
    this.hourMeterStart,
    this.hourMeterEnd,
    this.loadingLat,
    this.loadingLong,
    this.machineStart,
    this.machineEnd,
    this.createdBy,
    this.updatedBy,
    this.corporation,
    this.status,
    this.id,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        section: json["section"],
        hourMeterStart: json["hourMeterStart"],
        hourMeterEnd: json["hourMeterEnd"],
        loadingLat: json["loadingLat"],
        loadingLong: json["loadingLong"],
        machineStart: json["machineStart"],
        machineEnd: json["machineEnd"],
        createdBy: json["createdBy"],
        updatedBy: json["updatedBy"],
        corporation: json["corporation"],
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
        "section": section,
        "hourMeterStart": hourMeterStart,
        "hourMeterEnd": hourMeterEnd,
        "loadingLat": loadingLat,
        "loadingLong": loadingLong,
        "machineStart": machineStart,
        "machineEnd": machineEnd,
        "createdBy": createdBy,
        "updatedBy": updatedBy,
        "corporation": corporation,
        "status": status,
        "_id": id,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}
