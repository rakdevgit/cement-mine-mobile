// To parse this JSON data, do
//
//     final shiftPredataModel = shiftPredataModelFromJson(jsonString);

import 'dart:convert';

ShiftPredataModel shiftPredataModelFromJson(String str) =>
    ShiftPredataModel.fromJson(json.decode(str));

String shiftPredataModelToJson(ShiftPredataModel data) =>
    json.encode(data.toJson());

class ShiftPredataModel {
  PreShiftMetaData? data;
  String? message;

  ShiftPredataModel({
    this.data,
    this.message,
  });

  factory ShiftPredataModel.fromJson(Map<String, dynamic> json) =>
      ShiftPredataModel(
        data: json["data"] == null
            ? null
            : PreShiftMetaData.fromJson(json["data"]),
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "data": data?.toJson(),
        "message": message,
      };
}

class PreShiftMetaData {
  List<String>? shift;
  List<Pit>? pit;
  List<String>? section;
  List<LoadingUnit>? loadingUnit;

  PreShiftMetaData({
    this.shift,
    this.pit,
    this.section,
    this.loadingUnit,
  });

  factory PreShiftMetaData.fromJson(Map<String, dynamic> json) =>
      PreShiftMetaData(
        shift: json["shift"] == null
            ? []
            : List<String>.from(json["shift"]!.map((x) => x)),
        pit: json["pit"] == null
            ? []
            : List<Pit>.from(json["pit"]!.map((x) => Pit.fromJson(x))),
        section: json["section"] == null
            ? []
            : List<String>.from(json["section"]!.map((x) => x)),
        loadingUnit: json["loadingUnit"] == null
            ? []
            : List<LoadingUnit>.from(
                json["loadingUnit"]!.map((x) => LoadingUnit.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "shift": shift == null ? [] : List<dynamic>.from(shift!.map((x) => x)),
        "pit":
            pit == null ? [] : List<dynamic>.from(pit!.map((x) => x.toJson())),
        "section":
            section == null ? [] : List<dynamic>.from(section!.map((x) => x)),
        "loadingUnit": loadingUnit == null
            ? []
            : List<dynamic>.from(loadingUnit!.map((x) => x.toJson())),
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

class Pit {
  String? id;
  String? pitCode;
  String? pitName;
  String? mineralsName;
  String? locationcoords;
  String? pitArea;
  String? pitLength;
  String? pitWidth;
  String? pitDepth;
  String? pitStatus;
  String? mineId;
  String? corporation;
  bool? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  Pit({
    this.id,
    this.pitCode,
    this.pitName,
    this.mineralsName,
    this.locationcoords,
    this.pitArea,
    this.pitLength,
    this.pitWidth,
    this.pitDepth,
    this.pitStatus,
    this.mineId,
    this.corporation,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory Pit.fromJson(Map<String, dynamic> json) => Pit(
        id: json["_id"],
        pitCode: json["pitCode"],
        pitName: json["pitName"],
        mineralsName: json["mineralsName"],
        locationcoords: json["locationcoords"],
        pitArea: json["pitArea"],
        pitLength: json["pitLength"],
        pitWidth: json["pitWidth"],
        pitDepth: json["pitDepth"],
        pitStatus: json["pitStatus"],
        mineId: json["mineId"],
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
        "pitCode": pitCode,
        "pitName": pitName,
        "mineralsName": mineralsName,
        "locationcoords": locationcoords,
        "pitArea": pitArea,
        "pitLength": pitLength,
        "pitWidth": pitWidth,
        "pitDepth": pitDepth,
        "pitStatus": pitStatus,
        "mineId": mineId,
        "corporation": corporation,
        "status": status,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}
