// To parse this JSON data, do
//
//     final getWeighbridgeStartShiftModel = getWeighbridgeStartShiftModelFromJson(jsonString);

import 'dart:convert';

GetWeighbridgeStartShiftModel getWeighbridgeStartShiftModelFromJson(
        String str) =>
    GetWeighbridgeStartShiftModel.fromJson(json.decode(str));

String getWeighbridgeStartShiftModelToJson(
        GetWeighbridgeStartShiftModel data) =>
    json.encode(data.toJson());

class GetWeighbridgeStartShiftModel {
  String? message;
  Data? data;

  GetWeighbridgeStartShiftModel({
    this.message,
    this.data,
  });

  factory GetWeighbridgeStartShiftModel.fromJson(Map<String, dynamic> json) =>
      GetWeighbridgeStartShiftModel(
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "data": data?.toJson(),
      };
}

class Data {
  String? createdBy;
  dynamic updatedBy;
  String? corporation;
  bool? status;
  String? id;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  Data({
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
