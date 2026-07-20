// To parse this JSON data, do
//
//     final accessMemberListResponseModel = accessMemberListResponseModelFromJson(jsonString);

import 'dart:convert';

AccessMemberListResponseModel accessMemberListResponseModelFromJson(String str) => AccessMemberListResponseModel.fromJson(json.decode(str));

String accessMemberListResponseModelToJson(AccessMemberListResponseModel data) => json.encode(data.toJson());

class AccessMemberListResponseModel {
  bool? success;
  String? message;
  List<Datum>? data;
  int? code;

  AccessMemberListResponseModel({
    this.success,
    this.message,
    this.data,
    this.code,
  });

  factory AccessMemberListResponseModel.fromJson(Map<String, dynamic> json) => AccessMemberListResponseModel(
    success: json["success"],
    message: json["message"],
    data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
    code: json["code"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "code": code,
  };
}

class Datum {
  int? id;
  String? email;
  String? avatar;
  DateTime? emailVerifiedAt;
  String? accessLabel;
  String? status;

  Datum({
    this.id,
    this.email,
    this.avatar,
    this.emailVerifiedAt,
    this.accessLabel,
    this.status,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    email: json["email"],
    avatar: json["avatar"],
    emailVerifiedAt: json["email_verified_at"] == null ? null : DateTime.parse(json["email_verified_at"]),
    accessLabel: json["access_label"],
    status: json["status"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "email": email,
    "avatar": avatar,
    "email_verified_at": emailVerifiedAt?.toIso8601String(),
    "access_label": accessLabel,
    "status": status,
  };
}
