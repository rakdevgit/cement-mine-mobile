// To parse this JSON data, do
//
//     final getTripDataByDumperId = getTripDataByDumperIdFromJson(jsonString);

import 'dart:convert';

GetTripDataByDumperId getTripDataByDumperIdFromJson(String str) => GetTripDataByDumperId.fromJson(json.decode(str));

String getTripDataByDumperIdToJson(GetTripDataByDumperId data) => json.encode(data.toJson());

class GetTripDataByDumperId {
    TripDataList? tripData;
    String? message;

    GetTripDataByDumperId({
        this.tripData,
        this.message,
    });

    factory GetTripDataByDumperId.fromJson(Map<String, dynamic> json) => GetTripDataByDumperId(
        tripData: json["tripData"] == null ? null : TripDataList.fromJson(json["tripData"]),
        message: json["message"],
    );

    Map<String, dynamic> toJson() => {
        "tripData": tripData?.toJson(),
        "message": message,
    };
}

class TripDataList {
    String? id;
    Pit? pit;
    String? section;
    String? bench;
    Loading? loading;
    String? material;
    String? moistureContent;
    Dumper? dumper;
    Operator? loadingOperator;
    Operator? dumperOperator;
    String? subGrade;
    String? loadingStartTime;
    String? tripStatus;
    String? feedback;
    String? corporation;
    bool? status;
    String? createdBy;
    dynamic weight;
    bool? isWeightDone;
    DateTime? createdAt;
    DateTime? updatedAt;
    int? v;
    String? loadingEndTime;
    Destination? destination;

    TripDataList({
        this.id,
        this.pit,
        this.section,
        this.bench,
        this.loading,
        this.material,
        this.moistureContent,
        this.dumper,
        this.loadingOperator,
        this.dumperOperator,
        this.subGrade,
        this.loadingStartTime,
        this.tripStatus,
        this.feedback,
        this.corporation,
        this.status,
        this.createdBy,
        this.weight,
        this.isWeightDone,
        this.createdAt,
        this.updatedAt,
        this.v,
        this.loadingEndTime,
        this.destination,
    });

    factory TripDataList.fromJson(Map<String, dynamic> json) => TripDataList(
        id: json["_id"],
        pit: json["pit"] == null ? null : Pit.fromJson(json["pit"]),
        section: json["section"],
        bench: json["bench"],
        loading: json["loading"] == null ? null : Loading.fromJson(json["loading"]),
        material: json["material"],
        moistureContent: json["moistureContent"],
        dumper: json["dumper"] == null ? null : Dumper.fromJson(json["dumper"]),
        loadingOperator: json["loadingOperator"] == null ? null : Operator.fromJson(json["loadingOperator"]),
        dumperOperator: json["dumperOperator"] == null ? null : Operator.fromJson(json["dumperOperator"]),
        subGrade: json["subGrade"],
        loadingStartTime: json["loadingStartTime"],
        tripStatus: json["tripStatus"],
        feedback: json["feedback"],
        corporation: json["corporation"],
        status: json["status"],
        createdBy: json["createdBy"],
        weight: json["weight"],
        isWeightDone: json["isWeightDone"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        loadingEndTime: json["loadingEndTime"],
        destination: json["destination"] == null ? null : Destination.fromJson(json["destination"]),
    );

    Map<String, dynamic> toJson() => {
        "_id": id,
        "pit": pit?.toJson(),
        "section": section,
        "bench": bench,
        "loading": loading?.toJson(),
        "material": material,
        "moistureContent": moistureContent,
        "dumper": dumper?.toJson(),
        "loadingOperator": loadingOperator?.toJson(),
        "dumperOperator": dumperOperator?.toJson(),
        "subGrade": subGrade,
        "loadingStartTime": loadingStartTime,
        "tripStatus": tripStatus,
        "feedback": feedback,
        "corporation": corporation,
        "status": status,
        "createdBy": createdBy,
        "weight": weight,
        "isWeightDone": isWeightDone,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "loadingEndTime": loadingEndTime,
        "destination": destination?.toJson(),
    };
}

class Destination {
    String? id;
    String? destinationName;

    Destination({
        this.id,
        this.destinationName,
    });

    factory Destination.fromJson(Map<String, dynamic> json) => Destination(
        id: json["_id"],
        destinationName: json["destinationName"],
    );

    Map<String, dynamic> toJson() => {
        "_id": id,
        "destinationName": destinationName,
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

class Operator {
    String? id;
    String? operatorName;

    Operator({
        this.id,
        this.operatorName,
    });

    factory Operator.fromJson(Map<String, dynamic> json) => Operator(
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

class Pit {
    String? id;
    MineId? mineId;

    Pit({
        this.id,
        this.mineId,
    });

    factory Pit.fromJson(Map<String, dynamic> json) => Pit(
        id: json["_id"],
        mineId: json["mineId"] == null ? null : MineId.fromJson(json["mineId"]),
    );

    Map<String, dynamic> toJson() => {
        "_id": id,
        "mineId": mineId?.toJson(),
    };
}

class MineId {
    String? id;
    String? mineCode;

    MineId({
        this.id,
        this.mineCode,
    });

    factory MineId.fromJson(Map<String, dynamic> json) => MineId(
        id: json["_id"],
        mineCode: json["mineCode"],
    );

    Map<String, dynamic> toJson() => {
        "_id": id,
        "mineCode": mineCode,
    };
}
