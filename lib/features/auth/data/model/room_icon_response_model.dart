


// To parse this JSON data, do
//
//     final roomIconResponseModel = roomIconResponseModelFromJson(jsonString);

import 'dart:convert';

RoomIconResponseModel roomIconResponseModelFromJson(String str) => RoomIconResponseModel.fromJson(json.decode(str));

String roomIconResponseModelToJson(RoomIconResponseModel data) => json.encode(data.toJson());

class RoomIconResponseModel {
  bool success;
  String message;
  List<Datum> data;
  int code;

  RoomIconResponseModel({
    required this.success,
    required this.message,
    required this.data,
    required this.code,
  });

  factory RoomIconResponseModel.fromJson(Map<String, dynamic> json) => RoomIconResponseModel(
    success: json["success"],
    message: json["message"],
    data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
    code: json["code"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
    "code": code,
  };
}

class Datum {
  int id;
  int userId;
  int choresIconId;
  String? roomName;
  dynamic description;
  String status;

  Datum({
    required this.id,
    required this.userId,
    required this.choresIconId,
    required this.roomName,
    required this.description,
    required this.status,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    userId: json["user_id"],
    choresIconId: json["chores_icon_id"],
    roomName: json["room_name"],
    description: json["description"],
    status: json["status"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_id": userId,
    "chores_icon_id": choresIconId,
    "room_name": roomName,
    "description": description,
    "status": status,
  };
}
