


// To parse this JSON data, do
//
//     final assignPersonModel = assignPersonModelFromJson(jsonString);

import 'dart:convert';

AssignPersonModel assignPersonModelFromJson(String str) => AssignPersonModel.fromJson(json.decode(str));

String assignPersonModelToJson(AssignPersonModel data) => json.encode(data.toJson());

class AssignPersonModel {
  bool? success;
  String? message;
  List<PersonData>? data;
  int? code;

  AssignPersonModel({
    this.success,
    this.message,
    this.data,
    this.code,
  });

  factory AssignPersonModel.fromJson(Map<String, dynamic> json) => AssignPersonModel(
    success: json["success"],
    message: json["message"],
    data: json["data"] == null ? [] : List<PersonData>.from(json["data"]!.map((x) => PersonData.fromJson(x))),
    code: json["code"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "code": code,
  };
}

class PersonData {
  int? id;
  String? avatar;
  String? name;
  String? email;
  dynamic homeName;
  dynamic emailVerifiedAt;
  dynamic address;
  dynamic country;
  dynamic state;
  String? accessLabel;
  String? phone;
  String? status;
  int? isAdmin;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? stripeId;
  dynamic pmType;
  dynamic pmLastFour;
  dynamic trialEndsAt;
  int? parentId;

  PersonData({
    this.id,
    this.avatar,
    this.name,
    this.email,
    this.homeName,
    this.emailVerifiedAt,
    this.address,
    this.country,
    this.state,
    this.accessLabel,
    this.phone,
    this.status,
    this.isAdmin,
    this.createdAt,
    this.updatedAt,
    this.stripeId,
    this.pmType,
    this.pmLastFour,
    this.trialEndsAt,
    this.parentId,
  });

  factory PersonData.fromJson(Map<String, dynamic> json) {
    // Safely extract the name whether it's at the root level, user.name, or generated from email prefix
    String? parsedName = json["name"];
    if (parsedName == null && json["user"] != null) {
      parsedName = json["user"]["name"];
    }
    
    // Extract a beautiful name from email to avoid generic access labels like "Limited Access"
    if (parsedName == null && json["email"] != null && json["email"].toString().isNotEmpty) {
      final emailStr = json["email"].toString();
      final parts = emailStr.split('@');
      if (parts.isNotEmpty) {
        final namePart = parts[0];
        // Replace dots, underscores, hyphens with spaces
        final cleanName = namePart.replaceAll(RegExp(r'[._-]'), ' ');
        // Capitalize first letter of each word
        parsedName = cleanName.split(' ').map((word) {
          if (word.isEmpty) return '';
          return word[0].toUpperCase() + word.substring(1);
        }).join(' ').trim();
      }
    }

    if (parsedName == null && json["first_name"] != null) {
      parsedName = "${json['first_name']} ${json['last_name'] ?? ''}".trim();
    }

    return PersonData(
      id: json["id"],
      avatar: json["avatar"],
      name: parsedName,
      email: json["email"],
      homeName: json["home_name"],
      emailVerifiedAt: json["email_verified_at"],
      address: json["address"],
      country: json["country"],
      state: json["state"],
      accessLabel: json["access_label"],
      phone: json["phone"],
      status: json["status"],
      isAdmin: json["is_admin"],
      createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
      updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
      stripeId: json["stripe_id"],
      pmType: json["pm_type"],
      pmLastFour: json["pm_last_four"],
      trialEndsAt: json["trial_ends_at"],
      parentId: json["parent_id"],
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "avatar": avatar,
    "name": name,
    "email": email,
    "home_name": homeName,
    "email_verified_at": emailVerifiedAt,
    "address": address,
    "country": country,
    "state": state,
    "phone": phone,
    "status": status,
    "is_admin": isAdmin,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "stripe_id": stripeId,
    "pm_type": pmType,
    "pm_last_four": pmLastFour,
    "trial_ends_at": trialEndsAt,
    "parent_id": parentId,
  };
}
