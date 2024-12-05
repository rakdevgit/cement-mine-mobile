import 'dart:convert';

GetPreFeedingModel getPreFeedingDataFromJson(String str) =>
    GetPreFeedingModel.fromJson(json.decode(str));

String getPreFeedingDataToJson(GetPreFeedingModel data) =>
    json.encode(data.toJson());

class GetPreFeedingModel {
  String? message;
  GetPreFeedingData? data;

  GetPreFeedingModel({
    this.message,
    this.data,
  });

  factory GetPreFeedingModel.fromJson(Map<String, dynamic> json) =>
      GetPreFeedingModel(
        message: json["message"],
        data: json["data"] == null
            ? null
            : GetPreFeedingData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "data": data?.toJson(),
      };
}

class GetPreFeedingData {
  List<PlantId>? plantId;
  List<StockpileId>? stockpileId;
  List<Loading>? loading;
  List<LoadingOperator>? loadingOperator;
  List<Dumper>? dumper;
  List<DumperOperator>? dumperOperator;
  List<String>? minerals;

  GetPreFeedingData({
    this.plantId,
    this.stockpileId,
    this.loading,
    this.loadingOperator,
    this.dumper,
    this.dumperOperator,
    this.minerals,
  });

  factory GetPreFeedingData.fromJson(Map<String, dynamic> json) =>
      GetPreFeedingData(
        plantId: json["plantId"] == null
            ? []
            : List<PlantId>.from(
                json["plantId"]!.map((x) => PlantId.fromJson(x))),
        stockpileId: json["stockpileId"] == null
            ? []
            : List<StockpileId>.from(
                json["stockpileId"]!.map((x) => StockpileId.fromJson(x))),
        loading: json["loading"] == null
            ? []
            : List<Loading>.from(
                json["loading"]!.map((x) => Loading.fromJson(x))),
        loadingOperator: json["loadingOperator"] == null
            ? []
            : List<LoadingOperator>.from(json["loadingOperator"]!
                .map((x) => LoadingOperator.fromJson(x))),
        dumper: json["dumper"] == null
            ? []
            : List<Dumper>.from(json["dumper"]!.map((x) => Dumper.fromJson(x))),
        dumperOperator: json["dumperOperator"] == null
            ? []
            : List<DumperOperator>.from(
                json["dumperOperator"]!.map((x) => DumperOperator.fromJson(x))),
        minerals: json["minerals"] == null
            ? []
            : List<String>.from(json["minerals"]!.map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "plantId": plantId == null
            ? []
            : List<dynamic>.from(plantId!.map((x) => x.toJson())),
        "stockpileId": stockpileId == null
            ? []
            : List<dynamic>.from(stockpileId!.map((x) => x.toJson())),
        "loading": loading == null
            ? []
            : List<dynamic>.from(loading!.map((x) => x.toJson())),
        "loadingOperator": loadingOperator == null
            ? []
            : List<dynamic>.from(loadingOperator!.map((x) => x.toJson())),
        "dumper": dumper == null
            ? []
            : List<dynamic>.from(dumper!.map((x) => x.toJson())),
        "dumperOperator": dumperOperator == null
            ? []
            : List<dynamic>.from(dumperOperator!.map((x) => x.toJson())),
        "minerals":
            minerals == null ? [] : List<dynamic>.from(minerals!.map((x) => x)),
      };
}

class Dumper {
  String? id;
  String? dumperNumber;

  Dumper({
    this.id,
    this.dumperNumber,
  });

  factory Dumper.fromJson(Map<String, dynamic> json) => Dumper(
        id: json["_id"],
        dumperNumber: json["dumperNumber"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "dumperNumber": dumperNumber,
      };
}

class LoadingOperator {
  String? id;
  String? operatorName;

  LoadingOperator({
    this.id,
    this.operatorName,
  });

  factory LoadingOperator.fromJson(Map<String, dynamic> json) =>
      LoadingOperator(
        id: json["_id"],
        operatorName: json["operatorName"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "operatorName": operatorName,
      };
}

class DumperOperator {
  String? id;
  String? operatorName;

  DumperOperator({
    this.id,
    this.operatorName,
  });

  factory DumperOperator.fromJson(Map<String, dynamic> json) => DumperOperator(
        id: json["_id"],
        operatorName: json["operatorName"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "operatorName": operatorName,
      };
}

class Loading {
  String? id;
  String? unitId;

  Loading({
    this.id,
    this.unitId,
  });

  factory Loading.fromJson(Map<String, dynamic> json) => Loading(
        id: json["_id"],
        unitId: json["unitId"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "unitId": unitId,
      };
}

class PlantId {
  String? id;
  String? plantName;

  PlantId({
    this.id,
    this.plantName,
  });

  factory PlantId.fromJson(Map<String, dynamic> json) => PlantId(
        id: json["_id"],
        plantName: json["plantName"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "plantName": plantName,
      };
}

class StockpileId {
  String? id;
  String? stockpileName;

  StockpileId({
    this.id,
    this.stockpileName,
  });

  factory StockpileId.fromJson(Map<String, dynamic> json) => StockpileId(
        id: json["_id"],
        stockpileName: json["StockpileName"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "StockpileName": stockpileName,
      };
}
