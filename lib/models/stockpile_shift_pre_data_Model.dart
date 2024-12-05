// To parse this JSON data, do
//
//     final getStockpileShiftPreDataModel = getStockpileShiftPreDataModelFromJson(jsonString);

import 'dart:convert';

GetStockpileShiftPreDataModel getStockpileShiftPreDataModelFromJson(String str) => GetStockpileShiftPreDataModel.fromJson(json.decode(str));

String getStockpileShiftPreDataModelToJson(GetStockpileShiftPreDataModel data) => json.encode(data.toJson());

class GetStockpileShiftPreDataModel {
    StockpileShiftPreData? data;
    String? message;

    GetStockpileShiftPreDataModel({
        this.data,
        this.message,
    });

    factory GetStockpileShiftPreDataModel.fromJson(Map<String, dynamic> json) => GetStockpileShiftPreDataModel(
        data: json["data"] == null ? null : StockpileShiftPreData.fromJson(json["data"]),
        message: json["message"],
    );

    Map<String, dynamic> toJson() => {
        "data": data?.toJson(),
        "message": message,
    };
}

class StockpileShiftPreData {
    List<String>? shift;
    List<Stockpile>? stockpile;

    StockpileShiftPreData({
        this.shift,
        this.stockpile,
    });

    factory StockpileShiftPreData.fromJson(Map<String, dynamic> json) => StockpileShiftPreData(
        shift: json["shift"] == null ? [] : List<String>.from(json["shift"]!.map((x) => x)),
        stockpile: json["stockpile"] == null ? [] : List<Stockpile>.from(json["stockpile"]!.map((x) => Stockpile.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "shift": shift == null ? [] : List<dynamic>.from(shift!.map((x) => x)),
        "stockpile": stockpile == null ? [] : List<dynamic>.from(stockpile!.map((x) => x.toJson())),
    };
}

class Stockpile {
    String? id;
    String? stockpileName;

    Stockpile({
        this.id,
        this.stockpileName,
    });

    factory Stockpile.fromJson(Map<String, dynamic> json) => Stockpile(
        id: json["_id"],
        stockpileName: json["StockpileName"],
    );

    Map<String, dynamic> toJson() => {
        "_id": id,
        "StockpileName": stockpileName,
    };
}
