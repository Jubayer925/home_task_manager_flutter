

import 'dart:convert';

// To parse this JSON data, do
//
//     final profileResponseModel = profileResponseModelFromJson(jsonString);


ProfileResponseModel profileResponseModelFromJson(String str) => ProfileResponseModel.fromJson(json.decode(str));

String profileResponseModelToJson(ProfileResponseModel data) => json.encode(data.toJson());

class ProfileResponseModel {
  bool? success;
  String? message;
  Data? data;
  int? code;

  ProfileResponseModel({
    this.success,
    this.message,
    this.data,
    this.code,
  });

  factory ProfileResponseModel.fromJson(Map<String, dynamic> json) => ProfileResponseModel(
    success: json["success"],
    message: json["message"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
    code: json["code"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data?.toJson(),
    "code": code,
  };
}

class Data {
  User? user;

  Data({
    this.user,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    user: json["user"] == null ? null : User.fromJson(json["user"]),
  );

  Map<String, dynamic> toJson() => {
    "user": user?.toJson(),
  };
}

class User {
  int? id;
  String? avatar;
  String? name;
  String? email;
  dynamic homeName;
  DateTime? emailVerifiedAt;
  dynamic address;
  dynamic country;
  dynamic state;
  dynamic phone;
  String? status;
  int? isAdmin;
  dynamic verificationCode;
  DateTime? createdAt;
  DateTime? updatedAt;
  dynamic stripeId;
  dynamic pmType;
  dynamic pmLastFour;
  dynamic trialEndsAt;
  dynamic parentId;
  String? fcmToken;
  Addresses? addresses;

  User({
    this.id,
    this.avatar,
    this.name,
    this.email,
    this.homeName,
    this.emailVerifiedAt,
    this.address,
    this.country,
    this.state,
    this.phone,
    this.status,
    this.isAdmin,
    this.verificationCode,
    this.createdAt,
    this.updatedAt,
    this.stripeId,
    this.pmType,
    this.pmLastFour,
    this.trialEndsAt,
    this.parentId,
    this.fcmToken,
    this.addresses,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json["id"],
    avatar: json["avatar"],
    name: json["name"],
    email: json["email"],
    homeName: json["home_name"],
    emailVerifiedAt: json["email_verified_at"] == null ? null : DateTime.parse(json["email_verified_at"]),
    address: json["address"],
    country: json["country"],
    state: json["state"],
    phone: json["phone"],
    status: json["status"],
    isAdmin: json["is_admin"],
    verificationCode: json["verification_code"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    stripeId: json["stripe_id"],
    pmType: json["pm_type"],
    pmLastFour: json["pm_last_four"],
    trialEndsAt: json["trial_ends_at"],
    parentId: json["parent_id"],
    fcmToken: json["fcm_token"],
    addresses: json["addresses"] == null ? null : Addresses.fromJson(json["addresses"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "avatar": avatar,
    "name": name,
    "email": email,
    "home_name": homeName,
    "email_verified_at": emailVerifiedAt?.toIso8601String(),
    "address": address,
    "country": country,
    "state": state,
    "phone": phone,
    "status": status,
    "is_admin": isAdmin,
    "verification_code": verificationCode,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "stripe_id": stripeId,
    "pm_type": pmType,
    "pm_last_four": pmLastFour,
    "trial_ends_at": trialEndsAt,
    "parent_id": parentId,
    "fcm_token": fcmToken,
    "addresses": addresses?.toJson(),
  };
}

class Addresses {
  int? id;
  int? userId;
  String? homeName;
  dynamic propertyValue;
  String? address;


  Addresses({
    this.id,
    this.userId,
    this.homeName,
    this.propertyValue,
    this.address,
  });

  factory Addresses.fromJson(Map<String, dynamic> json) => Addresses(
    id: json["id"],
    userId: json["user_id"],
    homeName: json["home_name"],
    propertyValue: json["property_value"],
    address: json["address"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_id": userId,
    "home_name": homeName,
    "property_value": propertyValue,
    "address": address,
  };
}






