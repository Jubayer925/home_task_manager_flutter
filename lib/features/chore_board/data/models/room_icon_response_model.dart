
import 'dart:convert';

RoomIconResponseModel roomIconResponseModelFromJson(String str) => RoomIconResponseModel.fromJson(json.decode(str));

String roomIconResponseModelToJson(RoomIconResponseModel data) => json.encode(data.toJson());

class RoomIconResponseModel {
  bool? success;
  String? message;
  Data? data;
  int? code;

  RoomIconResponseModel({
    this.success,
    this.message,
    this.data,
    this.code,
  });

  factory RoomIconResponseModel.fromJson(Map<String, dynamic> json) => RoomIconResponseModel(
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
  List<Chore>? chores;

  Data({
    this.chores,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    chores: json["chores"] == null ? [] : List<Chore>.from(json["chores"]!.map((x) => Chore.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "chores": chores == null ? [] : List<dynamic>.from(chores!.map((x) => x.toJson())),
  };
}

class Chore {
  int? id;
  String? title;
  String? status;
  String? iconUrl;

  Chore({
    this.id,
    this.title,
    this.status,
    this.iconUrl,
  });

  factory Chore.fromJson(Map<String, dynamic> json) => Chore(
    id: json["id"],
    title: json["title"],
    status: json["status"],
    iconUrl: json["icon_url"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "status": status,
    "icon_url": iconUrl,
  };
}
