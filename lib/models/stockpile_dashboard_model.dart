// To parse this JSON data, do
//
//     final stockpileDashboardModel = stockpileDashboardModelFromJson(jsonString);

import 'dart:convert';

StockpileDashboardModel stockpileDashboardModelFromJson(String str) =>
    StockpileDashboardModel.fromJson(json.decode(str));

String stockpileDashboardModelToJson(StockpileDashboardModel data) =>
    json.encode(data.toJson());

class StockpileDashboardModel {
  String? message;
  StockpileDashboardData? data;

  StockpileDashboardModel({
    this.message,
    this.data,
  });

  factory StockpileDashboardModel.fromJson(Map<String, dynamic> json) =>
      StockpileDashboardModel(
        message: json["message"],
        data: json["data"] == null
            ? null
            : StockpileDashboardData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "data": data?.toJson(),
      };
}

class StockpileDashboardData {
  String? supervisor;
  String? shift;
  num? mineralTrips;
  num? totalTrips;
  num? mineralExtracted;
  num? totalCompletedTrips;
  num? totalInProgressTrips;
  Rom? rom1;
  Rom? rom2;
  Rom? rom3;
  num? totalTripDispatch;
  num? totalClosingBalance;
  String? openingBalance;

  StockpileDashboardData({
    this.supervisor,
    this.shift,
    this.mineralTrips,
    this.totalTrips,
    this.mineralExtracted,
    this.totalCompletedTrips,
    this.totalInProgressTrips,
    this.rom1,
    this.rom2,
    this.rom3,
    this.totalTripDispatch,
    this.totalClosingBalance,
    this.openingBalance,
  });

  factory StockpileDashboardData.fromJson(Map<String, dynamic> json) =>
      StockpileDashboardData(
        // supervisor: json["supervisor"],
        // shift: json["shift"],
        // mineralTrips: json["mineralTrips"],
        // totalTrips: json["totalTrips"],
        // mineralExtracted: json["mineralExtracted"] == null
        //     ? null
        //     : (json["mineralExtracted"] is String
        //         ? double.parse(json["mineralExtracted"])
        //         : json["mineralExtracted"].toDouble()),
        // totalCompletedTrips: json["totalCompletedTrips"],
        // totalInProgressTrips: json["totalInProgressTrips"],
        // rom1: json["ROM1"] == null ? null : Rom.fromJson(json["ROM1"]),
        // rom2: json["ROM2"] == null ? null : Rom.fromJson(json["ROM2"]),
        // rom3: json["ROM3"] == null ? null : Rom.fromJson(json["ROM3"]),
        // totalTripDispatch: json["totalTripDispatch"],
        // totalClosingBalance: json["totalClosingBalance"] == null
        //     ? null
        //     : (json["totalClosingBalance"] is String
        //         ? double.parse(json["totalClosingBalance"])
        //         : json["totalClosingBalance"].toDouble()),
        // openingBalance: json["openingBalance"],
        supervisor: json["supervisor"],
        shift: json["shift"],
        mineralTrips: json["mineralTrips"],
        totalTrips: json["totalTrips"],
        mineralExtracted: json["mineralExtracted"],
        totalCompletedTrips: json["totalCompletedTrips"],
        totalInProgressTrips: json["totalInProgressTrips"],
        rom1: json["ROM1"] == null ? null : Rom.fromJson(json["ROM1"]),
        rom2: json["ROM2"] == null ? null : Rom.fromJson(json["ROM2"]),
        rom3: json["ROM3"] == null ? null : Rom.fromJson(json["ROM3"]),
        totalTripDispatch: json["totalTripDispatch"],
        totalClosingBalance: json["totalClosingBalance"],
        openingBalance: json["openingBalance"],
      );

  Map<String, dynamic> toJson() => {
        "supervisor": supervisor,
        "shift": shift,
        "mineralTrips": mineralTrips,
        "totalTrips": totalTrips,
        "mineralExtracted": mineralExtracted,
        "totalCompletedTrips": totalCompletedTrips,
        "totalInProgressTrips": totalInProgressTrips,
        "ROM1": rom1?.toJson(),
        "ROM2": rom2?.toJson(),
        "ROM3": rom3?.toJson(),
        "totalTripDispatch": totalTripDispatch,
        "totalClosingBalance": totalClosingBalance,
        "openingBalance": openingBalance,
      };
}

class Rom {
  num? count;
  num? weight;
  num? dispatchWeight;
  num? closingBalance;

  Rom({
    this.count,
    this.weight,
    this.dispatchWeight,
    this.closingBalance,
  });

  factory Rom.fromJson(Map<String, dynamic> json) => Rom(
        // count: json["count"],
        // weight: json["weight"] == null
        //     ? null
        //     : (json["weight"] is Strings
        //         ? double.parse(json["weight"])
        //         : json["weight"].toDouble()),
        // dispatchWeight: json["dispatchWeight"],
        // closingBalance: json["closingBalance"]?.toDouble(),
        count: json["count"],
        weight: json["weight"],
        dispatchWeight: json["dispatchWeight"],
        closingBalance: json["closingBalance"],
      );

  Map<String, dynamic> toJson() => {
        "count": count,
        "weight": weight,
        "dispatchWeight": dispatchWeight,
        "closingBalance": closingBalance,
      };
}
