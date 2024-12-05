// To parse this JSON data, do
//
//     final weighbridgeDashboardModel = weighbridgeDashboardModelFromJson(jsonString);

import 'dart:convert';

WeighbridgeDashboardModel weighbridgeDashboardModelFromJson(String str) =>
    WeighbridgeDashboardModel.fromJson(json.decode(str));

String weighbridgeDashboardModelToJson(WeighbridgeDashboardModel data) =>
    json.encode(data.toJson());

class WeighbridgeDashboardModel {
  String? message;
  WeighbridgeDashboardData? data;

  WeighbridgeDashboardModel({
    this.message,
    this.data,
  });

  factory WeighbridgeDashboardModel.fromJson(Map<String, dynamic> json) =>
      WeighbridgeDashboardModel(
        message: json["message"],
        data: json["data"] == null
            ? null
            : WeighbridgeDashboardData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "data": data?.toJson(),
      };
}

class WeighbridgeDashboardData {
  String? supervisor;
  int? totalTripsWithWeightDone;
  String? shift;
  double? totalWeight;
  Rom? rom1;
  Rom? rom2;
  Rom? rom3;
  List<Latest>? latestInProgressTrips;
  List<Latest>? latestCompletedTripsPrevDay;

  WeighbridgeDashboardData({
    this.supervisor,
    this.totalTripsWithWeightDone,
    this.shift,
    this.totalWeight,
    this.rom1,
    this.rom2,
    this.rom3,
    this.latestInProgressTrips,
    this.latestCompletedTripsPrevDay,
  });

  factory WeighbridgeDashboardData.fromJson(Map<String, dynamic> json) =>
      WeighbridgeDashboardData(
        supervisor: json["supervisor"],
        totalTripsWithWeightDone: json["totalTripsWithWeightDone"],
        shift: json["shift"],
        totalWeight: json["totalWeight"] == null
            ? null
            : (json["totalWeight"] is String
                ? double.parse(json["totalWeight"])
                : json["totalWeight"].toDouble()),
        rom1: json["ROM1"] == null ? null : Rom.fromJson(json["ROM1"]),
        rom2: json["ROM2"] == null ? null : Rom.fromJson(json["ROM2"]),
        rom3: json["ROM3"] == null ? null : Rom.fromJson(json["ROM3"]),
        latestInProgressTrips: json["latestInProgressTrips"] == null
            ? []
            : List<Latest>.from(
                json["latestInProgressTrips"]!.map((x) => Latest.fromJson(x))),
        latestCompletedTripsPrevDay: json["latestCompletedTripsPrevDay"] == null
            ? []
            : List<Latest>.from(json["latestCompletedTripsPrevDay"]!
                .map((x) => Latest.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "supervisor": supervisor,
        "totalTripsWithWeightDone": totalTripsWithWeightDone,
        "shift": shift,
        "totalWeight": totalWeight,
        "ROM1": rom1?.toJson(),
        "ROM2": rom2?.toJson(),
        "ROM3": rom3?.toJson(),
        "latestInProgressTrips": latestInProgressTrips == null
            ? []
            : List<dynamic>.from(latestInProgressTrips!.map((x) => x.toJson())),
        "latestCompletedTripsPrevDay": latestCompletedTripsPrevDay == null
            ? []
            : List<dynamic>.from(
                latestCompletedTripsPrevDay!.map((x) => x.toJson())),
      };
}

class Latest {
  String? dumperNumber;
  double? weight;
  String? time;

  Latest({
    this.dumperNumber,
    this.weight,
    this.time,
  });

  factory Latest.fromJson(Map<String, dynamic> json) => Latest(
        dumperNumber: json["dumperNumber"],
        weight: json["weight"] == null
            ? null
            : (json["weight"] is String
                ? double.parse(json["weight"])
                : json["weight"].toDouble()),
        time: json["time"],
      );

  Map<String, dynamic> toJson() => {
        "dumperNumber": dumperNumber,
        "weight": weight,
        "time": time,
      };
}

class Rom {
  int? count;
  double? weight;

  Rom({
    this.count,
    this.weight,
  });

  factory Rom.fromJson(Map<String, dynamic> json) => Rom(
        count: json["count"],
        weight: json["weight"] == null
            ? null
            : (json["weight"] is String
                ? double.parse(json["weight"])
                : json["weight"].toDouble()),
      );

  Map<String, dynamic> toJson() => {
        "count": count,
        "weight": weight,
      };
}
