

import 'dart:convert';

AccessListResponseModel accessListResponseModelFromJson(String str) => AccessListResponseModel.fromJson(json.decode(str));

String accessListResponseModelToJson(AccessListResponseModel data) => json.encode(data.toJson());

class AccessListResponseModel {
  bool? success;
  String? message;
  Data? data;
  int? code;

  AccessListResponseModel({
    this.success,
    this.message,
    this.data,
    this.code,
  });

  factory AccessListResponseModel.fromJson(Map<String, dynamic> json) => AccessListResponseModel(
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
  User? user;
  List<Access>? access;

  Data({
    this.user,
    this.access,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    user: json["user"] == null ? null : User.fromJson(json["user"]),
    access: json["access"] == null ? [] : List<Access>.from(json["access"]!.map((x) => Access.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "user": user?.toJson(),
    "access": access == null ? [] : List<dynamic>.from(access!.map((x) => x.toJson())),
  };
}

class Access {
  int? id;
  int? parentId;
  int? subUserId;
  String? moduleName;
  int? canView;
  int? canAdd;
  int? canEdit;
  DateTime? createdAt;
  DateTime? updatedAt;

  Access({
    this.id,
    this.parentId,
    this.subUserId,
    this.moduleName,
    this.canView,
    this.canAdd,
    this.canEdit,
    this.createdAt,
    this.updatedAt,
  });

  factory Access.fromJson(Map<String, dynamic> json) => Access(
    id: json["id"],
    parentId: json["parent_id"],
    subUserId: json["sub_user_id"],
    moduleName: json["module_name"],
    canView: json["can_view"],
    canAdd: json["can_add"],
    canEdit: json["can_edit"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "parent_id": parentId,
    "sub_user_id": subUserId,
    "module_name": moduleName,
    "can_view": canView,
    "can_add": canAdd,
    "can_edit": canEdit,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}

class User {
  int? id;
  String? name;
  String? email;

  User({
    this.id,
    this.name,
    this.email,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json["id"],
    name: json["name"],
    email: json["email"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "email": email,
  };
}
