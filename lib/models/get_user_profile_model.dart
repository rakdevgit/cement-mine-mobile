// To parse this JSON data, do
//
//     final getUserProfile = getUserProfileFromJson(jsonString);

import 'dart:convert';

GetUserProfile getUserProfileFromJson(String str) =>
    GetUserProfile.fromJson(json.decode(str));

String getUserProfileToJson(GetUserProfile data) => json.encode(data.toJson());

class GetUserProfile {
  String? message;
  Data? data;

  GetUserProfile({
    this.message,
    this.data,
  });

  factory GetUserProfile.fromJson(Map<String, dynamic> json) => GetUserProfile(
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "data": data?.toJson(),
      };
}

class Data {
  String? id;
  String? fullname;
  String? email;
  String? phone;
  String? corporation;
  String? profilePic;
  Mine? mine;
  Role? role;
  String? supervisorId;
  dynamic token;
  String? address;
  dynamic city;
  dynamic state;
  dynamic country;
  bool? status;
  dynamic createdBy;
  dynamic deletedBy;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  Data({
    this.id,
    this.fullname,
    this.email,
    this.phone,
    this.corporation,
    this.profilePic,
    this.mine,
    this.role,
    this.supervisorId,
    this.token,
    this.address,
    this.city,
    this.state,
    this.country,
    this.status,
    this.createdBy,
    this.deletedBy,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["_id"],
        fullname: json["fullname"],
        email: json["email"],
        phone: json["phone"],
        corporation: json["corporation"],
        profilePic: json["profilePic"],
        mine: json["mine"] == null ? null : Mine.fromJson(json["mine"]),
        role: json["role"] == null ? null : Role.fromJson(json["role"]),
        supervisorId: json["supervisorId"],
        token: json["token"],
        address: json["address"],
        city: json["city"],
        state: json["state"],
        country: json["country"],
        status: json["status"],
        createdBy: json["createdBy"],
        deletedBy: json["deletedBy"],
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
        "fullname": fullname,
        "email": email,
        "phone": phone,
        "corporation": corporation,
        "profilePic": profilePic,
        "mine": mine?.toJson(),
        "role": role?.toJson(),
        "supervisorId": supervisorId,
        "token": token,
        "address": address,
        "city": city,
        "state": state,
        "country": country,
        "status": status,
        "createdBy": createdBy,
        "deletedBy": deletedBy,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}

class Mine {
  String? id;
  String? registrationNumber;
  String? mineCode;
  String? mineralsName;
  String? village;
  String? taluka;
  String? postOffice;
  String? district;
  String? state;
  String? pincode;
  String? phoneNo;
  String? email;
  String? mobileNo;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;
  String? corporation;
  bool? status;

  Mine({
    this.id,
    this.registrationNumber,
    this.mineCode,
    this.mineralsName,
    this.village,
    this.taluka,
    this.postOffice,
    this.district,
    this.state,
    this.pincode,
    this.phoneNo,
    this.email,
    this.mobileNo,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.corporation,
    this.status,
  });

  factory Mine.fromJson(Map<String, dynamic> json) => Mine(
        id: json["_id"],
        registrationNumber: json["registrationNumber"],
        mineCode: json["mineCode"],
        mineralsName: json["mineralsName"],
        village: json["village"],
        taluka: json["taluka"],
        postOffice: json["postOffice"],
        district: json["district"],
        state: json["state"],
        pincode: json["pincode"],
        phoneNo: json["phoneNo"],
        email: json["email"],
        mobileNo: json["mobileNo"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        corporation: json["corporation"],
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "registrationNumber": registrationNumber,
        "mineCode": mineCode,
        "mineralsName": mineralsName,
        "village": village,
        "taluka": taluka,
        "postOffice": postOffice,
        "district": district,
        "state": state,
        "pincode": pincode,
        "phoneNo": phoneNo,
        "email": email,
        "mobileNo": mobileNo,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "corporation": corporation,
        "status": status,
      };
}

class Role {
  String? id;
  String? name;
  String? corporation;
  bool? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  Role({
    this.id,
    this.name,
    this.corporation,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory Role.fromJson(Map<String, dynamic> json) => Role(
        id: json["_id"],
        name: json["name"],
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
        "name": name,
        "corporation": corporation,
        "status": status,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}
