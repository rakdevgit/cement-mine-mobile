import 'dart:convert';

GetShiftDataModel getShiftDataModelFromJson(String str) =>
    GetShiftDataModel.fromJson(json.decode(str));

String getShiftDataModelToJson(GetShiftDataModel data) =>
    json.encode(data.toJson());

class GetShiftDataModel {
  String? message;
  EndShiftData? data;
  int? runningTimeInMinutes;
  String? totalShiftTime;
  String? idleTime;

  GetShiftDataModel({
    this.message,
    this.data,
    this.runningTimeInMinutes,
    this.totalShiftTime,
    this.idleTime,
  });

  factory GetShiftDataModel.fromJson(Map<String, dynamic> json) =>
      GetShiftDataModel(
        message: json["message"],
        data: json["data"] == null ? null : EndShiftData.fromJson(json["data"]),
        runningTimeInMinutes: json["runningTimeInMinutes"],
        totalShiftTime: json["totalShiftTime"],
        idleTime: json["idleTime"],
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "data": data?.toJson(),
        "runningTimeInMinutes": runningTimeInMinutes,
        "totalShiftTime": totalShiftTime,
        "idleTime": idleTime,
      };
}

class EndShiftData {
  String? id;
  String? section;
  String? hourMeterStart;
  dynamic hourMeterEnd;
  String? loadingLat;
  String? loadingLong;
  DateTime? machineStart;
  dynamic machineEnd;
  String? shiftStartTime;
  String? shiftEndTime;
  String? createdBy;
  String? updatedBy;
  String? corporation;
  bool? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;
  String? machineStartTime;
  LoadingUnit? loadingUnit;
  String? pit;
  String? shiftName;
  String? whyRestart;

  EndShiftData({
    this.id,
    this.section,
    this.hourMeterStart,
    this.hourMeterEnd,
    this.loadingLat,
    this.loadingLong,
    this.machineStart,
    this.machineEnd,
    this.shiftStartTime,
    this.shiftEndTime,
    this.createdBy,
    this.updatedBy,
    this.corporation,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.machineStartTime,
    this.loadingUnit,
    this.pit,
    this.shiftName,
    this.whyRestart,
  });

  factory EndShiftData.fromJson(Map<String, dynamic> json) => EndShiftData(
        id: json["_id"],
        section: json["section"],
        hourMeterStart: json["hourMeterStart"],
        hourMeterEnd: json["hourMeterEnd"],
        loadingLat: json["loadingLat"],
        loadingLong: json["loadingLong"],
        machineStart: json["machineStart"] == null
            ? null
            : DateTime.parse(json["machineStart"]),
        machineEnd: json["machineEnd"],
        shiftStartTime: json["shiftStartTime"],
        shiftEndTime: json["shiftEndTime"],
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
        machineStartTime: json["MachineStartTime"],
        loadingUnit: json["loadingUnit"] == null
            ? null
            : LoadingUnit.fromJson(json["loadingUnit"]),
        pit: json["pit"],
        shiftName: json["shiftName"],
        whyRestart: json["whyRestart"],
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
        "shiftStartTime": shiftStartTime,
        "shiftEndTime": shiftEndTime,
        "createdBy": createdBy,
        "updatedBy": updatedBy,
        "corporation": corporation,
        "status": status,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "MachineStartTime": machineStartTime,
        "loadingUnit": loadingUnit?.toJson(),
        "pit": pit,
        "shiftName": shiftName,
        "whyRestart": whyRestart,
      };
}

class LoadingUnit {
  String? id;
  String? unitId;
  String? corporation;
  bool? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  LoadingUnit({
    this.id,
    this.unitId,
    this.corporation,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory LoadingUnit.fromJson(Map<String, dynamic> json) => LoadingUnit(
        id: json["_id"],
        unitId: json["unitId"],
        corporation: json["corporation"],
        status: json["status"],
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
        "unitId": unitId,
        "corporation": corporation,
        "status": status,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}
