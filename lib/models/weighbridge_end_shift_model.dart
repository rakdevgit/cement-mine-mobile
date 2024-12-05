// To parse this JSON data, do
//
//     final weighbridgeEndShiftModel = weighbridgeEndShiftModelFromJson(jsonString);

import 'dart:convert';

WeighbridgeEndShiftModel weighbridgeEndShiftModelFromJson(String str) =>
    WeighbridgeEndShiftModel.fromJson(json.decode(str));

String weighbridgeEndShiftModelToJson(WeighbridgeEndShiftModel data) =>
    json.encode(data.toJson());

class WeighbridgeEndShiftModel {
  String? message;
  WeighbridgeShiftData? data;

  WeighbridgeEndShiftModel({
    this.message,
    this.data,
  });

  factory WeighbridgeEndShiftModel.fromJson(Map<String, dynamic> json) =>
      WeighbridgeEndShiftModel(
        message: json["message"],
        data: json["data"] == null
            ? null
            : WeighbridgeShiftData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "data": data?.toJson(),
      };
}

class WeighbridgeShiftData {
  String? id;
  String? createdBy;
  String? updatedBy;
  String? corporation;
  bool? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;
  String? weighbridge;
  String? shiftName;
  String? startTime;
  String? endTime;

  WeighbridgeShiftData({
    this.id,
    this.createdBy,
    this.updatedBy,
    this.corporation,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.weighbridge,
    this.shiftName,
    this.startTime,
    this.endTime,
  });

  factory WeighbridgeShiftData.fromJson(Map<String, dynamic> json) =>
      WeighbridgeShiftData(
        id: json["_id"],
        createdBy: json["createdBy"],
        updatedBy: json["updatedBy"],
        corporation: json["corporation"],
        status: json["status"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        weighbridge: json["Weighbridge"],
        shiftName: json["shiftName"],
        startTime: json["startTime"],
        endTime: json["endTime"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "createdBy": createdBy,
        "updatedBy": updatedBy,
        "corporation": corporation,
        "status": status,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "Weighbridge": weighbridge,
        "shiftName": shiftName,
        "startTime": startTime,
        "endTime": endTime,
      };
}
