


// To parse this JSON data, do
//
//     final vaultNotificationModel = vaultNotificationModelFromJson(jsonString);

import 'dart:convert';

VaultNotificationModel vaultNotificationModelFromJson(String str) => VaultNotificationModel.fromJson(json.decode(str));

String vaultNotificationModelToJson(VaultNotificationModel data) => json.encode(data.toJson());

class VaultNotificationModel {
  bool? success;
  String? message;
  List<VaultNotifcationData>? data;
  int? code;

  VaultNotificationModel({
    this.success,
    this.message,
    this.data,
    this.code,
  });

  factory VaultNotificationModel.fromJson(Map<String, dynamic> json) => VaultNotificationModel(
    success: json["success"],
    message: json["message"],
    data: json["data"] == null ? [] : List<VaultNotifcationData>.from(json["data"]!.map((x) => VaultNotifcationData.fromJson(x))),
    code: json["code"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "code": code,
  };
}

class VaultNotifcationData {
  int? id;
  String? type;
  String? message;

  VaultNotifcationData({
    this.id,
    this.type,
    this.message,
  });

  factory VaultNotifcationData.fromJson(Map<String, dynamic> json) => VaultNotifcationData(
    id: json["id"],
    type: json["type"],
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "type": type,
    "message": message,
  };
}
