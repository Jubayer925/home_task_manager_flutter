

import 'dart:convert';

TodayTaskModel todayTaskModelFromJson(String str) => TodayTaskModel.fromJson(json.decode(str));

String todayTaskModelToJson(TodayTaskModel data) => json.encode(data.toJson());

class TodayTaskModel {
  bool? success;
  String? message;
  List<TaskData>? data;
  int? code;

  TodayTaskModel({
    this.success,
    this.message,
    this.data,
    this.code,
  });

  factory TodayTaskModel.fromJson(Map<String, dynamic> json) => TodayTaskModel(
    success: json["success"],
    message: json["message"],
    data: (json["data"] != null && json["data"] is List)
        ? List<TaskData>.from(json["data"]!.map((x) => TaskData.fromJson(x)))
        : [],
    code: json["code"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "code": code,
  };
}

class TaskData {
  int? id;
  int? userId;
  String? type;
  String? title;
  DateTime? date;
  String? startTime;
  String? endTime;
  String? category;
  AssignedBy? assignedBy;
  String? colorCode;
  int? hightPriority;
  String? status;
  DateTime? createdAt;
  DateTime? updatedAt;

  TaskData({
    this.id,
    this.userId,
    this.type,
    this.title,
    this.date,
    this.startTime,
    this.endTime,
    this.category,
    this.assignedBy,
    this.colorCode,
    this.hightPriority,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory TaskData.fromJson(Map<String, dynamic> json) => TaskData(
    id: json["id"],
    userId: json["user_id"],
    type: json["type"],
    title: json["title"],
    date: json["date"] == null ? null : DateTime.parse(json["date"]),
    startTime: json["start_time"],
    endTime: json["end_time"],
    category: json["category"],
    assignedBy: json["assigned_by"] == null ? null : AssignedBy.fromJson(json["assigned_by"]),
    colorCode: json["color_code"],
    hightPriority: json["hight_priority"],
    status: json["status"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_id": userId,
    "type": type,
    "title": title,
    "date": "${date!.year.toString().padLeft(4, '0')}-${date!.month.toString().padLeft(2, '0')}-${date!.day.toString().padLeft(2, '0')}",
    "start_time": startTime,
    "end_time": endTime,
    "category": category,
    "assigned_by": assignedBy?.toJson(),
    "color_code": colorCode,
    "hight_priority": hightPriority,
    "status": status,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}

class AssignedBy {
  int? id;
  String? name;
  String? avatar;

  AssignedBy({
    this.id,
    this.name,
    this.avatar,
  });

  factory AssignedBy.fromJson(Map<String, dynamic> json) => AssignedBy(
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
