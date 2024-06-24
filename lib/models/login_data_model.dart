// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

LoginDataModel loginDataModelFromJson(String str) => LoginDataModel.fromJson(json.decode(str));

String loginDataModelToJson(LoginDataModel data) => json.encode(data.toJson());

class LoginDataModel {
    String? id;
    String? supervisorId;
    String? email;
    String? phone;
    String? location;
    String? mineId;
    String? token;

    LoginDataModel({
        this.id,
        this.supervisorId,
        this.email,
        this.phone,
        this.location,
        this.mineId,
        this.token,
    });

    // factory LoginDataModel.fromJson(Map<String, dynamic> json) => LoginDataModel(
    //     id: json["_id"],
    //     supervisorId: json["supervisorId"],
    //     email: json["email"],
    //     phone: json["phone"],
    //     location: json["location"],
    //     mineId: json["mineId"],
    //     token: json["token"],
    // );

    // Map<String, dynamic> toJson() => {
    //     "_id": id,
    //     "supervisorId": supervisorId,
    //     "email": email,
    //     "phone": phone,
    //     "location": location,
    //     "mineId": mineId,
    //     "token": token,
    // };

  LoginDataModel copyWith({
    String? id,
    String? supervisorId,
    String? email,
    String? phone,
    String? location,
    String? mineId,
    String? token,
  }) {
    return LoginDataModel(
      id: id ?? this.id,
      supervisorId: supervisorId ?? this.supervisorId,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      location: location ?? this.location,
      mineId: mineId ?? this.mineId,
      token: token ?? this.token,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'supervisorId': supervisorId,
      'email': email,
      'phone': phone,
      'location': location,
      'mineId': mineId,
      'token': token,
    };
  }

  factory LoginDataModel.fromMap(Map<String, dynamic> map) {
    return LoginDataModel(
      id: map['id'] != null ? map['id'] as String : null,
      supervisorId: map['supervisorId'] != null ? map['supervisorId'] as String : null,
      email: map['email'] != null ? map['email'] as String : null,
      phone: map['phone'] != null ? map['phone'] as String : null,
      location: map['location'] != null ? map['location'] as String : null,
      mineId: map['mineId'] != null ? map['mineId'] as String : null,
      token: map['token'] != null ? map['token'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory LoginDataModel.fromJson(String source) => LoginDataModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'LoginDataModel(id: $id, supervisorId: $supervisorId, email: $email, phone: $phone, location: $location, mineId: $mineId, token: $token)';
  }

  @override
  bool operator ==(covariant LoginDataModel other) {
    if (identical(this, other)) return true;
  
    return 
      other.id == id &&
      other.supervisorId == supervisorId &&
      other.email == email &&
      other.phone == phone &&
      other.location == location &&
      other.mineId == mineId &&
      other.token == token;
  }

  @override
  int get hashCode {
    return id.hashCode ^
      supervisorId.hashCode ^
      email.hashCode ^
      phone.hashCode ^
      location.hashCode ^
      mineId.hashCode ^
      token.hashCode;
  }
}
