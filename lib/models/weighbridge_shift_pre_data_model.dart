// To parse this JSON data, do
//
//     final getWeighbridgeShiftPreDataModel = getWeighbridgeShiftPreDataModelFromJson(jsonString);

import 'dart:convert';

GetWeighbridgeShiftPreDataModel getWeighbridgeShiftPreDataModelFromJson(
        String str) =>
    GetWeighbridgeShiftPreDataModel.fromJson(json.decode(str));

String getWeighbridgeShiftPreDataModelToJson(
        GetWeighbridgeShiftPreDataModel data) =>
    json.encode(data.toJson());

class GetWeighbridgeShiftPreDataModel {
  WeighbridgeShiftPreData? data;
  String? message;

  GetWeighbridgeShiftPreDataModel({
    this.data,
    this.message,
  });

  factory GetWeighbridgeShiftPreDataModel.fromJson(Map<String, dynamic> json) =>
      GetWeighbridgeShiftPreDataModel(
        data: json["data"] == null ? null : WeighbridgeShiftPreData.fromJson(json["data"]),
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "data": data?.toJson(),
        "message": message,
      };
}

class WeighbridgeShiftPreData {
  List<String>? shift;
  List<Weighbridge>? weighbridge;

  WeighbridgeShiftPreData({
    this.shift,
    this.weighbridge,
  });

  factory WeighbridgeShiftPreData.fromJson(Map<String, dynamic> json) => WeighbridgeShiftPreData(
        shift: json["shift"] == null
            ? []
            : List<String>.from(json["shift"]!.map((x) => x)),
        weighbridge: json["weighbridge"] == null
            ? []
            : List<Weighbridge>.from(
                json["weighbridge"]!.map((x) => Weighbridge.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "shift": shift == null ? [] : List<dynamic>.from(shift!.map((x) => x)),
        "weighbridge": weighbridge == null
            ? []
            : List<dynamic>.from(weighbridge!.map((x) => x.toJson())),
      };
}

class Weighbridge {
  String? id;
  String? weighbridgeName;

  Weighbridge({
    this.id,
    this.weighbridgeName,
  });

  factory Weighbridge.fromJson(Map<String, dynamic> json) => Weighbridge(
        id: json["_id"],
        weighbridgeName: json["WeighbridgeName"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "WeighbridgeName": weighbridgeName,
      };
}
