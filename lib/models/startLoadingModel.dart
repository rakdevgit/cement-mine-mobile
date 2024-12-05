import 'dart:convert';

StartLoadingModel startLoadingModelFromJson(String str) => StartLoadingModel.fromJson(json.decode(str));

String startLoadingModelToJson(StartLoadingModel data) => json.encode(data.toJson());

class StartLoadingModel {
    String? message;
    StartLoadingData? data;

    StartLoadingModel({
        this.message,
        this.data,
    });

    factory StartLoadingModel.fromJson(Map<String, dynamic> json) => StartLoadingModel(
        message: json["message"],
        data: json["data"] == null ? null : StartLoadingData.fromJson(json["data"]),
    );

    Map<String, dynamic> toJson() => {
        "message": message,
        "data": data?.toJson(),
    };
}

class StartLoadingData {
    String? pit;
    String? bench;
    String? loading;
    String? material;
    String? dumper;
    String? loadingOperator;
    String? dumperOperator;
    String? startTime;
    String? tripStatus;
    String? id;
    DateTime? createdAt;
    DateTime? updatedAt;
    int? v;

    StartLoadingData({
        this.pit,
        this.bench,
        this.loading,
        this.material,
        this.dumper,
        this.loadingOperator,
        this.dumperOperator,
        this.startTime,
        this.tripStatus,
        this.id,
        this.createdAt,
        this.updatedAt,
        this.v,
    });

    factory StartLoadingData.fromJson(Map<String, dynamic> json) => StartLoadingData(
        pit: json["pit"],
        bench: json["bench"],
        loading: json["loading"],
        material: json["material"],
        dumper: json["dumper"],
        loadingOperator: json["loadingOperator"],
        dumperOperator: json["dumperOperator"],
        startTime: json["startTime"],
        tripStatus: json["tripStatus"],
        id: json["_id"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
    );

    Map<String, dynamic> toJson() => {
        "pit": pit,
        "bench": bench,
        "loading": loading,
        "material": material,
        "dumper": dumper,
        "loadingOperator": loadingOperator,
        "dumperOperator": dumperOperator,
        "startTime": startTime,
        "tripStatus": tripStatus,
        "_id": id,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
    };
}
