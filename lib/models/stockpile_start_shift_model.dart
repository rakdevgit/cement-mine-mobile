// To parse this JSON data, do
//
//     final getStockpileShiftDataModel = getStockpileShiftDataModelFromJson(jsonString);

import 'dart:convert';

GetStockpileShiftDataModel getStockpileShiftDataModelFromJson(String str) => GetStockpileShiftDataModel.fromJson(json.decode(str));

String getStockpileShiftDataModelToJson(GetStockpileShiftDataModel data) => json.encode(data.toJson());

class GetStockpileShiftDataModel {
    String? message;
    GetStockpileShiftData? data;

    GetStockpileShiftDataModel({
        this.message,
        this.data,
    });

    factory GetStockpileShiftDataModel.fromJson(Map<String, dynamic> json) => GetStockpileShiftDataModel(
        message: json["message"],
        data: json["data"] == null ? null : GetStockpileShiftData.fromJson(json["data"]),
    );

    Map<String, dynamic> toJson() => {
        "message": message,
        "data": data?.toJson(),
    };
}

class GetStockpileShiftData {
    String? createdBy;
    dynamic updatedBy;
    String? corporation;
    bool? status;
    String? id;
    DateTime? createdAt;
    DateTime? updatedAt;
    int? v;

    GetStockpileShiftData({
        this.createdBy,
        this.updatedBy,
        this.corporation,
        this.status,
        this.id,
        this.createdAt,
        this.updatedAt,
        this.v,
    });

    factory GetStockpileShiftData.fromJson(Map<String, dynamic> json) => GetStockpileShiftData(
        createdBy: json["createdBy"],
        updatedBy: json["updatedBy"],
        corporation: json["corporation"],
        status: json["status"],
        id: json["_id"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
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
