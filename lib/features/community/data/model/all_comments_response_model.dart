

import 'dart:convert';

AllCommentsResponseModel allCommentsResponseModelFromJson(String str) => AllCommentsResponseModel.fromJson(json.decode(str));

String allCommentsResponseModelToJson(AllCommentsResponseModel data) => json.encode(data.toJson());

class AllCommentsResponseModel {
  bool success;
  String message;
  List<AllCommentsData> data;
  int code;

  AllCommentsResponseModel({
    required this.success,
    required this.message,
    required this.data,
    required this.code,
  });

  factory AllCommentsResponseModel.fromJson(Map<String, dynamic> json) => AllCommentsResponseModel(
    success: json["success"],
    message: json["message"],
    data: List<AllCommentsData>.from(json["data"].map((x) => AllCommentsData.fromJson(x))),
    code: json["code"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
    "code": code,
  };
}

class AllCommentsData {
  int id;
  int articleId;
  int userId;
  String content;
  DateTime createdAt;
  DateTime updatedAt;
  int likesCount;
  bool isLike;
  User user;

  AllCommentsData({
    required this.id,
    required this.articleId,
    required this.userId,
    required this.content,
    required this.createdAt,
    required this.updatedAt,
    required this.likesCount,
    required this.isLike,
    required this.user,
  });

  factory AllCommentsData.fromJson(Map<String, dynamic> json) => AllCommentsData(
    id: json["id"],
    articleId: json["article_id"],
    userId: json["user_id"],
    content: json["content"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
    likesCount: json["likes_count"],
    isLike: json["is_like"],
    user: User.fromJson(json["user"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "article_id": articleId,
    "user_id": userId,
    "content": content,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
    "likes_count": likesCount,
    "is_like": isLike,
    "user": user.toJson(),
  };
}

class User {
  int id;
  String name;
  String avatar;

  User({
    required this.id,
    required this.name,
    required this.avatar,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json["id"],
    name: json["name"],
    avatar: json["avatar"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "avatar": avatar,
  };
}
