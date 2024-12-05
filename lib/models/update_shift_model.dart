// To parse this JSON data, do
//
//     final getUpdateShiftModel = getUpdateShiftModelFromJson(jsonString);

import 'dart:convert';

GetUpdateShiftModel getUpdateShiftModelFromJson(String str) => GetUpdateShiftModel.fromJson(json.decode(str));

String getUpdateShiftModelToJson(GetUpdateShiftModel data) => json.encode(data.toJson());

class GetUpdateShiftModel {
    String? message;
    UpdateShiftData? data;

    GetUpdateShiftModel({
        this.message,
        this.data,
    });

    factory GetUpdateShiftModel.fromJson(Map<String, dynamic> json) => GetUpdateShiftModel(
        message: json["message"],
        data: json["data"] == null ? null : UpdateShiftData.fromJson(json["data"]),
    );

    Map<String, dynamic> toJson() => {
        "message": message,
        "data": data?.toJson(),
    };
}

class UpdateShiftData {
    String? id;
    String? section;
    String? hourMeterStart;
    dynamic hourMeterEnd;
    String? loadingLat;
    String? loadingLong;
    DateTime? machineStart;
    dynamic machineEnd;
    String? createdBy;
    String? updatedBy;
    String? corporation;
    bool? status;
    DateTime? createdAt;
    DateTime? updatedAt;
    int? v;
    String? loadingUnit;
    String? pit;
    String? shiftName;
    String? startTime;

    UpdateShiftData({
        this.id,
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
        this.createdAt,
        this.updatedAt,
        this.v,
        this.loadingUnit,
        this.pit,
        this.shiftName,
        this.startTime,
    });

    factory UpdateShiftData.fromJson(Map<String, dynamic> json) => UpdateShiftData(
        id: json["_id"],
        section: json["section"],
        hourMeterStart: json["hourMeterStart"],
        hourMeterEnd: json["hourMeterEnd"],
        loadingLat: json["loadingLat"],
        loadingLong: json["loadingLong"],
        machineStart: json["machineStart"] == null ? null : DateTime.parse(json["machineStart"]),
        machineEnd: json["machineEnd"],
        createdBy: json["createdBy"],
        updatedBy: json["updatedBy"],
        corporation: json["corporation"],
        status: json["status"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        loadingUnit: json["loadingUnit"],
        pit: json["pit"],
        shiftName: json["shiftName"],
        startTime: json["startTime"],
    );

    Map<String, dynamic> toJson() => {
        "_id": id,
        "section": section,
        "hourMeterStart": hourMeterStart,
        "hourMeterEnd": hourMeterEnd,
        "loadingLat": loadingLat,
        "loadingLong": loadingLong,
        "machineStart": machineStart?.toIso8601String(),
        "machineEnd": machineEnd,
        "createdBy": createdBy,
        "updatedBy": updatedBy,
        "corporation": corporation,
        "status": status,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "loadingUnit": loadingUnit,
        "pit": pit,
        "shiftName": shiftName,
        "startTime": startTime,
    };
}
