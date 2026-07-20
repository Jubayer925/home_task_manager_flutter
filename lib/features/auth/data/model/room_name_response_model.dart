

import 'dart:convert';

RoomNamesResponseModel roomNamesResponseModelFromJson(String str) => RoomNamesResponseModel.fromJson(json.decode(str));

String roomNamesResponseModelToJson(RoomNamesResponseModel data) => json.encode(data.toJson());

class RoomNamesResponseModel {
  bool? success;
  String? message;
  List<RoomDataModel>? data;
  int? code;

  RoomNamesResponseModel({
    this.success,
    this.message,
    this.data,
    this.code,
  });

  factory RoomNamesResponseModel.fromJson(Map<String, dynamic> json) => RoomNamesResponseModel(
    success: json["success"],
    message: json["message"],
    data: json["data"] == null ? [] : List<RoomDataModel>.from(json["data"]!.map((x) => RoomDataModel.fromJson(x))),
    code: json["code"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "code": code,
  };
}

class RoomDataModel {
  int? id;
  int? userId;
  int? choresIconId;
  String? roomName;
  dynamic description;
  String? status;
  dynamic roomCleanlinessScore;
  dynamic houseCleanlinessScore;

  RoomDataModel({
    this.id,
    this.userId,
    this.choresIconId,
    this.roomName,
    this.description,
    this.status,
    this.roomCleanlinessScore,
    this.houseCleanlinessScore,
  });

  factory RoomDataModel.fromJson(Map<String, dynamic> json) => RoomDataModel(
    id: json["id"],
    userId: json["user_id"],
    choresIconId: json["chores_icon_id"],
    roomName: json["room_name"],
    description: json["description"],
    status: json["status"],
    roomCleanlinessScore: json["room_cleanliness_score"],
    houseCleanlinessScore: json["house_cleanliness_score"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_id": userId,
    "chores_icon_id": choresIconId,
    "room_name": roomName,
    "description": description,
    "status": status,
    "room_cleanliness_score": roomCleanlinessScore,
    "house_cleanliness_score": houseCleanlinessScore,
  };

  /// ✅ COPY WITH (IMPORTANT)
  RoomDataModel copyWith({
    int? id,
    int? userId,
    int? choresIconId,
    String? roomName,
    dynamic description,
    String? status,
    dynamic roomCleanlinessScore,
    dynamic houseCleanlinessScore,
  }) {
    return RoomDataModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      choresIconId: choresIconId ?? this.choresIconId,
      roomName: roomName ?? this.roomName,
      description: description ?? this.description,
      status: status ?? this.status,
      roomCleanlinessScore:
      roomCleanlinessScore ?? this.roomCleanlinessScore,
      houseCleanlinessScore:
      houseCleanlinessScore ?? this.houseCleanlinessScore,
    );
  }

}
