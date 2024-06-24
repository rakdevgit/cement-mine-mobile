// ignore_for_file: public_member_api_docs, sort_constructors_first
// To parse this JSON data, do
//
//     final pitBenchModel = pitBenchModelFromJson(jsonString);

import 'dart:convert';

import 'package:flutter/foundation.dart';

PitBenchModel pitBenchModelFromJson(String str) => PitBenchModel.fromJson(json.decode(str));

String pitBenchModelToJson(PitBenchModel data) => json.encode(data.toJson());

class PitBenchModel {
    String? message;
    List<PitBenchData>? data;

    PitBenchModel({
        this.message,
        this.data,
    });

    // factory PitBenchModel.fromJson(Map<String, dynamic> json) => PitBenchModel(
    //     message: json["message"],
    //     data: json["data"] == null ? [] : List<PitBenchData>.from(json["data"]!.map((x) => PitBenchData.fromJson(x))),
    // );

    // Map<String, dynamic> toJson() => {
    //     "message": message,
    //     "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    // };

  PitBenchModel copyWith({
    String? message,
    List<PitBenchData>? data,
  }) {
    return PitBenchModel(
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'message': message,
      'data': data?.map((x) => x.toMap()).toList(),
    };
  }

  factory PitBenchModel.fromMap(Map<String, dynamic> map) {
    return PitBenchModel(
      message: map['message'] != null ? map['message'] as String : null,
      data: map['data'] != null ? List<PitBenchData>.from((map['data'] as List<int>).map<PitBenchData?>((x) => PitBenchData.fromMap(x as Map<String,dynamic>),),) : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory PitBenchModel.fromJson(String source) => PitBenchModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'PitBenchModel(message: $message, data: $data)';

  @override
  bool operator ==(covariant PitBenchModel other) {
    if (identical(this, other)) return true;
  
    return 
      other.message == message &&
      listEquals(other.data, data);
  }

  @override
  int get hashCode => message.hashCode ^ data.hashCode;
}

class PitBenchData {
    String? id;
    String? pit;
    String? benchName;
    String? benchLocation;
    DateTime? createdAt;
    DateTime? updatedAt;
    int? v;

    PitBenchData({
        this.id,
        this.pit,
        this.benchName,
        this.benchLocation,
        this.createdAt,
        this.updatedAt,
        this.v,
    });

    // factory PitBenchData.fromJson(Map<String, dynamic> json) => PitBenchData(
    //     id: json["_id"],
    //     pit: json["pit"],
    //     benchName: json["benchName"],
    //     benchLocation: json["benchLocation"],
    //     createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
    //     updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
    //     v: json["__v"],
    // );

    // Map<String, dynamic> toJson() => {
    //     "_id": id,
    //     "pit": pit,
    //     "benchName": benchName,
    //     "benchLocation": benchLocation,
    //     "createdAt": createdAt?.toIso8601String(),
    //     "updatedAt": updatedAt?.toIso8601String(),
    //     "__v": v,
    // };

  PitBenchData copyWith({
    String? id,
    String? pit,
    String? benchName,
    String? benchLocation,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? v,
  }) {
    return PitBenchData(
      id: id ?? this.id,
      pit: pit ?? this.pit,
      benchName: benchName ?? this.benchName,
      benchLocation: benchLocation ?? this.benchLocation,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      v: v ?? this.v,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'pit': pit,
      'benchName': benchName,
      'benchLocation': benchLocation,
      'createdAt': createdAt?.millisecondsSinceEpoch,
      'updatedAt': updatedAt?.millisecondsSinceEpoch,
      'v': v,
    };
  }

  factory PitBenchData.fromMap(Map<String, dynamic> map) {
    return PitBenchData(
      id: map['id'] != null ? map['id'] as String : null,
      pit: map['pit'] != null ? map['pit'] as String : null,
      benchName: map['benchName'] != null ? map['benchName'] as String : null,
      benchLocation: map['benchLocation'] != null ? map['benchLocation'] as String : null,
      createdAt: map['createdAt'] != null ? DateTime.fromMillisecondsSinceEpoch(map['createdAt'] as int) : null,
      updatedAt: map['updatedAt'] != null ? DateTime.fromMillisecondsSinceEpoch(map['updatedAt'] as int) : null,
      v: map['v'] != null ? map['v'] as int : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory PitBenchData.fromJson(String source) => PitBenchData.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'PitBenchData(id: $id, pit: $pit, benchName: $benchName, benchLocation: $benchLocation, createdAt: $createdAt, updatedAt: $updatedAt, v: $v)';
  }

  @override
  bool operator ==(covariant PitBenchData other) {
    if (identical(this, other)) return true;
  
    return 
      other.id == id &&
      other.pit == pit &&
      other.benchName == benchName &&
      other.benchLocation == benchLocation &&
      other.createdAt == createdAt &&
      other.updatedAt == updatedAt &&
      other.v == v;
  }

  @override
  int get hashCode {
    return id.hashCode ^
      pit.hashCode ^
      benchName.hashCode ^
      benchLocation.hashCode ^
      createdAt.hashCode ^
      updatedAt.hashCode ^
      v.hashCode;
  }
}
