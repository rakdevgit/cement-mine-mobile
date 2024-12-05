// To parse this JSON data, do
//
//     final stockpileEndShiftModel = stockpileEndShiftModelFromJson(jsonString);

import 'dart:convert';

StockpileEndShiftModel stockpileEndShiftModelFromJson(String str) =>
    StockpileEndShiftModel.fromJson(json.decode(str));

String stockpileEndShiftModelToJson(StockpileEndShiftModel data) =>
    json.encode(data.toJson());

class StockpileEndShiftModel {
  String? message;
  StockpileShiftData? data;

  StockpileEndShiftModel({
    this.message,
    this.data,
  });

  factory StockpileEndShiftModel.fromJson(Map<String, dynamic> json) =>
      StockpileEndShiftModel(
        message: json["message"],
        data: json["data"] == null
            ? null
            : StockpileShiftData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "data": data?.toJson(),
      };
}

class StockpileShiftData {
  String? id;
  String? createdBy;
  String? updatedBy;
  String? corporation;
  bool? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;
  String? shiftName;
  String? startTime;
  String? stockpile;
  String? endTime;

  StockpileShiftData({
    this.id,
    this.createdBy,
    this.updatedBy,
    this.corporation,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.shiftName,
    this.startTime,
    this.stockpile,
    this.endTime,
  });

  factory StockpileShiftData.fromJson(Map<String, dynamic> json) =>
      StockpileShiftData(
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
        shiftName: json["shiftName"],
        startTime: json["startTime"],
        stockpile: json["stockpile"],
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
        "shiftName": shiftName,
        "startTime": startTime,
        "stockpile": stockpile,
        "endTime": endTime,
      };
}
