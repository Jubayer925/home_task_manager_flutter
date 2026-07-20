

import 'dart:convert';

EnergyCardModel energyCardModelFromJson(String str) => EnergyCardModel.fromJson(json.decode(str));

String energyCardModelToJson(EnergyCardModel data) => json.encode(data.toJson());

class EnergyCardModel {
  bool? success;
  String? message;
  Data? data;
  int? code;

  EnergyCardModel({
    this.success,
    this.message,
    this.data,
    this.code,
  });

  factory EnergyCardModel.fromJson(Map<String, dynamic> json) => EnergyCardModel(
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
  int? percentage;
  String? direction;
  int? currentUsage;
  String? unit;

  Data({
    this.percentage,
    this.direction,
    this.currentUsage,
    this.unit,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    percentage: json["percentage"],
    direction: json["direction"],
    currentUsage: json["current_usage"],
    unit: json["unit"],
  );

  Map<String, dynamic> toJson() => {
    "percentage": percentage,
    "direction": direction,
    "current_usage": currentUsage,
    "unit": unit,
  };
}
