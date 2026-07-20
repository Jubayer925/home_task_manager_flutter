


import 'dart:convert';

CategoryListResponseModel categoryListResponseModelFromJson(String str) => CategoryListResponseModel.fromJson(json.decode(str));

String categoryListResponseModelToJson(CategoryListResponseModel data) => json.encode(data.toJson());

class CategoryListResponseModel {
  bool? success;
  String? message;
  List<CategoryList>? data;
  int? code;

  CategoryListResponseModel({
    this.success,
    this.message,
    this.data,
    this.code,
  });

  factory CategoryListResponseModel.fromJson(Map<String, dynamic> json) => CategoryListResponseModel(
    success: json["success"],
    message: json["message"],
    data: json["data"] == null ? [] : List<CategoryList>.from(json["data"]!.map((x) => CategoryList.fromJson(x))),
    code: json["code"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "code": code,
  };
}

class CategoryList {
  int? id;
  String? name;
  String? shortContent;
  String? slug;
  String? icon;
  int? sort;
  String? status;
  DateTime? createdAt;
  DateTime? updatedAt;

  CategoryList({
    this.id,
    this.name,
    this.shortContent,
    this.slug,
    this.icon,
    this.sort,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory CategoryList.fromJson(Map<String, dynamic> json) => CategoryList(
    id: json["id"],
    name: json["name"],
    shortContent: json["short_content"],
    slug: json["slug"],
    icon: json["icon"],
    sort: json["sort"],
    status: json["status"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "short_content": shortContent,
    "slug": slug,
    "icon": icon,
    "sort": sort,
    "status": status,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}
