

import 'dart:convert';

FavouriteResponseModel favouriteResponseModelFromJson(String str) => FavouriteResponseModel.fromJson(json.decode(str));

String favouriteResponseModelToJson(FavouriteResponseModel data) => json.encode(data.toJson());

class FavouriteResponseModel {
  bool? success;
  String? message;
  FavourtieData? data;
  int? code;

  FavouriteResponseModel({
    this.success,
    this.message,
    this.data,
    this.code,
  });

  factory FavouriteResponseModel.fromJson(Map<String, dynamic> json) => FavouriteResponseModel(
    success: json["success"],
    message: json["message"],
    data: json["data"] == null ? null : FavourtieData.fromJson(json["data"]),
    code: json["code"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data?.toJson(),
    "code": code,
  };
}

class FavourtieData {
  int? id;
  int? articlesCategoryId;
  int? userId;
  String? title;
  String? description;
  String? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? likesCount;

  FavourtieData({
    this.id,
    this.articlesCategoryId,
    this.userId,
    this.title,
    this.description,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.likesCount,
  });

  factory FavourtieData.fromJson(Map<String, dynamic> json) => FavourtieData(
    id: json["id"],
    articlesCategoryId: json["articles_category_id"],
    userId: json["user_id"],
    title: json["title"],
    description: json["description"],
    status: json["status"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    likesCount: json["likes_count"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "articles_category_id": articlesCategoryId,
    "user_id": userId,
    "title": title,
    "description": description,
    "status": status,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "likes_count": likesCount,
  };
}
