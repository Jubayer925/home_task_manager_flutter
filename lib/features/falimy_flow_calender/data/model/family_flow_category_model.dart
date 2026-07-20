// To parse this JSON data, do
//
//     final familyFlowCategoryModel = familyFlowCategoryModelFromJson(jsonString);

import 'dart:convert';

FamilyFlowCategoryModel familyFlowCategoryModelFromJson(String str) => FamilyFlowCategoryModel.fromJson(json.decode(str));

String familyFlowCategoryModelToJson(FamilyFlowCategoryModel data) => json.encode(data.toJson());

class FamilyFlowCategoryModel {
  bool? success;
  String? message;
  List<CategoryListData>? data;
  int? code;

  FamilyFlowCategoryModel({
    this.success,
    this.message,
    this.data,
    this.code,
  });

  factory FamilyFlowCategoryModel.fromJson(Map<String, dynamic> json) => FamilyFlowCategoryModel(
    success: json["success"],
    message: json["message"],
    data: json["data"] == null ? [] : List<CategoryListData>.from(json["data"]!.map((x) => CategoryListData.fromJson(x))),
    code: json["code"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "code": code,
  };
}

class CategoryListData {
  int? id;
  String? name;
  String? slug;
  int? sort;
  String? status;
  DateTime? createdAt;
  DateTime? updatedAt;

  CategoryListData({
    this.id,
    this.name,
    this.slug,
    this.sort,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory CategoryListData.fromJson(Map<String, dynamic> json) => CategoryListData(
    id: json["id"],
    name: json["name"],
    slug: json["slug"],
    sort: json["sort"],
    status: json["status"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "slug": slug,
    "sort": sort,
    "status": status,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}
