


import 'dart:convert';

// ArticleResponseModel articleResponseModelFromJson(String str) =>
//     ArticleResponseModel.fromJson(json.decode(str));
//
// String articleResponseModelToJson(ArticleResponseModel data) =>
//     json.encode(data.toJson());
//
// class ArticleResponseModel {
//   bool? success;
//   String? message;
//   List<ArticleData>? data;
//   int? code;
//
//   ArticleResponseModel({
//     this.success,
//     this.message,
//     this.data,
//     this.code,
//   });
//
//   factory ArticleResponseModel.fromJson(Map<String, dynamic> json) =>
//       ArticleResponseModel(
//         success: json["success"],
//         message: json["message"],
//         data: json["data"] == null
//             ? []
//             : List<ArticleData>.from(
//             json["data"].map((x) => ArticleData.fromJson(x))),
//         code: json["code"],
//       );
//
//   Map<String, dynamic> toJson() => {
//     "success": success,
//     "message": message,
//     "data": data == null
//         ? []
//         : List<dynamic>.from(data!.map((x) => x.toJson())),
//     "code": code,
//   };
// }
//
//
// class ArticleData {
//   int? id;
//   int? articlesCategoryId;
//   int? userId;
//   String? title;
//   String? description;
//   String? status;
//   DateTime? createdAt;
//   DateTime? updatedAt;
//   int likesCount;
//   bool isLiked;
//   ArticleCategory? articleCategory;
//   User? user;
//
//   ArticleData({
//     this.id,
//     this.articlesCategoryId,
//     this.userId,
//     this.title,
//     this.description,
//     this.status,
//     this.createdAt,
//     this.updatedAt,
//     this.likesCount = 0,
//     this.isLiked = false,
//     this.articleCategory,
//     this.user,
//   });
//
//   factory ArticleData.fromJson(Map<String, dynamic> json) => ArticleData(
//     id: json["id"],
//     articlesCategoryId: json["articles_category_id"],
//     userId: json["user_id"],
//     title: json["title"],
//     description: json["description"],
//     status: json["status"],
//     createdAt: DateTime.parse(json["created_at"]),
//     updatedAt: DateTime.parse(json["updated_at"]),
//     likesCount: json["likes_count"] ?? 0,
//     isLiked: false,
//     articleCategory: json["article_category"] == null
//         ? null
//         : ArticleCategory.fromJson(json["article_category"]),
//     user: json["user"] == null ? null : User.fromJson(json["user"]),
//   );
//
//   /// REQUIRED FOR GETX UPDATE
//   ArticleData copyWith({
//     int? likesCount,
//     bool? isLiked,
//   }) {
//     return ArticleData(
//       id: id,
//       articlesCategoryId: articlesCategoryId,
//       userId: userId,
//       title: title,
//       description: description,
//       status: status,
//       createdAt: createdAt,
//       updatedAt: updatedAt,
//       likesCount: likesCount ?? this.likesCount,
//       isLiked: isLiked ?? this.isLiked,
//       articleCategory: articleCategory,
//       user: user,
//     );
//   }
//
//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "articles_category_id": articlesCategoryId,
//     "user_id": userId,
//     "title": title,
//     "description": description,
//     "status": status,
//     "created_at": createdAt?.toIso8601String(),
//     "updated_at": updatedAt?.toIso8601String(),
//     "likes_count": likesCount,
//     "article_category": articleCategory?.toJson(),
//     "user": user?.toJson(),
//   };
// }
//
//
// class ArticleCategory {
//   int? id;
//   String? name;
//
//   ArticleCategory({
//     this.id,
//     this.name,
//   });
//
//   factory ArticleCategory.fromJson(Map<String, dynamic> json) =>
//       ArticleCategory(
//         id: json["id"],
//         name: json["name"],
//       );
//
//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "name": name,
//   };
// }
//
//
// class User {
//   int? id;
//   String? name;
//   String? avatar;
//
//   User({
//     this.id,
//     this.name,
//     this.avatar,
//   });
//
//   factory User.fromJson(Map<String, dynamic> json) => User(
//     id: json["id"],
//     name: json["name"],
//     avatar: json["avatar"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "name": name,
//     "avatar": avatar,
//   };
// }




// To parse this JSON data, do
//
//     final articleResponseModel = articleResponseModelFromJson(jsonString);


ArticleResponseModel articleResponseModelFromJson(String str) => ArticleResponseModel.fromJson(json.decode(str));

String articleResponseModelToJson(ArticleResponseModel data) => json.encode(data.toJson());

class ArticleResponseModel {
  bool? success;
  String? message;
  List<ArticleData>? data;
  int? code;

  ArticleResponseModel({
    this.success,
    this.message,
    this.data,
    this.code,
  });

  factory ArticleResponseModel.fromJson(Map<String, dynamic> json) => ArticleResponseModel(
    success: json["success"],
    message: json["message"],
    data: json["data"] == null ? [] : List<ArticleData>.from(json["data"]!.map((x) => ArticleData.fromJson(x))),
    code: json["code"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "code": code,
  };
}

class ArticleData {
  int? id;
  int? articlesCategoryId;
  int? userId;
  String? title;
  String? description;
  String? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? likesCount;

  int? commentsCount; /// ✅ FIX 1: Added commentsCount

  bool? isLike;
  ArticleCategory? articleCategory;
  User? user;
  LatestComment? latestComment;

  ArticleData({
    this.id,
    this.articlesCategoryId,
    this.userId,
    this.title,
    this.description,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.likesCount,
    this.commentsCount, /// ✅ FIX 2
    this.isLike,
    this.articleCategory,
    this.user,
    this.latestComment,
  });

  factory ArticleData.fromJson(Map<String, dynamic> json) => ArticleData(
    id: json["id"],
    articlesCategoryId: json["articles_category_id"],
    userId: json["user_id"],
    title: json["title"],
    description: json["description"],
    status: json["status"],
    createdAt: json["created_at"] == null
        ? null
        : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null
        ? null
        : DateTime.parse(json["updated_at"]),

    likesCount: json["likes_count"] ?? 0,

    commentsCount: json["comments_count"] ?? 0, /// ✅ FIX 3

    isLike: json["is_like"] == 1 || json["is_like"] == true,

    articleCategory: json["article_category"] == null
        ? null
        : ArticleCategory.fromJson(json["article_category"]),

    user: json["user"] == null ? null : User.fromJson(json["user"]),
    latestComment: json["latest_comment"] == null ? null : LatestComment.fromJson(json["latest_comment"]),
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

    "comments_count": commentsCount,

    "is_like": isLike,
    "article_category": articleCategory?.toJson(),
    "user": user?.toJson(),
    "latest_comment": latestComment?.toJson(),
  };
}

class LatestComment {
  int? id;
  int? articleId;
  int? userId;
  String? content;
  String? timeAgo;
  User? user;

  LatestComment({
    this.id,
    this.articleId,
    this.userId,
    this.content,
    this.timeAgo,
    this.user,
  });

  factory LatestComment.fromJson(Map<String, dynamic> json) => LatestComment(
    id: json["id"],
    articleId: json["article_id"],
    userId: json["user_id"],
    content: json["content"],
    timeAgo: json["time_ago"],
    user: json["user"] == null ? null : User.fromJson(json["user"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "article_id": articleId,
    "user_id": userId,
    "content": content,
    "time_ago": timeAgo,
    "user": user?.toJson(),
  };
}




class ArticleCategory {
  int? id;
  String? name;

  ArticleCategory({
    this.id,
    this.name,
  });

  factory ArticleCategory.fromJson(Map<String, dynamic> json) => ArticleCategory(
    id: json["id"],
    name: json["name"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
  };
}

class User {
  String? name;
  String? avatar;

  User({
    this.name,
    this.avatar,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    name: json["name"],
    avatar: json["avatar"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "avatar": avatar,
  };
}
