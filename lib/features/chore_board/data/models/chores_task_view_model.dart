


import 'dart:convert';

class ChoresTaskViewResponseModel {
  bool? success;
  String? message;
  TaskData? data;
  int? code;

  ChoresTaskViewResponseModel({
    this.success,
    this.message,
    this.data,
    this.code,
  });

  factory ChoresTaskViewResponseModel.fromRawJson(String str) => ChoresTaskViewResponseModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ChoresTaskViewResponseModel.fromJson(Map<String, dynamic> json) => ChoresTaskViewResponseModel(
    success: json["success"],
    message: json["message"],
    data: json["data"] == null ? null : TaskData.fromJson(json["data"]),
    code: json["code"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data?.toJson(),
    "code": code,
  };
}


class TaskData {
  int? id;
  String? roomName;
  dynamic description;
  String? status;
  String? choreIcon;
  dynamic roomCleanlinessScore;
  List<Task>? tasks;

  TaskData({
    this.id,
    this.roomName,
    this.description,
    this.status,
    this.choreIcon,
    this.roomCleanlinessScore,
    this.tasks,
  });

  factory TaskData.fromRawJson(String str) =>
      TaskData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory TaskData.fromJson(Map<String, dynamic> json) => TaskData(
    id: json["id"],
    roomName: json["room_name"],
    description: json["description"],
    status: json["status"],
    choreIcon: json["chore_icon"],
    roomCleanlinessScore: json["room_cleanliness_score"], // ✅ MAP
    tasks: json["tasks"] == null
        ? []
        : List<Task>.from(
        json["tasks"].map((x) => Task.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "room_name": roomName,
    "description": description,
    "status": status,
    "chore_icon": choreIcon,
    "room_cleanliness_score": roomCleanlinessScore, // ✅ ADD
    "tasks": tasks == null
        ? []
        : List<dynamic>.from(tasks!.map((x) => x.toJson())),
  };
}


class ChoreIcon {
  int? id;
  String? title;
  String? status;
  String? iconUrl;

  ChoreIcon({
    this.id,
    this.title,
    this.status,
    this.iconUrl,
  });

  factory ChoreIcon.fromRawJson(String str) => ChoreIcon.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ChoreIcon.fromJson(Map<String, dynamic> json) => ChoreIcon(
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


class Task {
  int? id;
  String? title;
  DateTime? lastCleaned;
  int? frequency;
  int? daysPassed;
  double? overdueRatio;
  dynamic cleanlinessScore;
  double? taskScore;
  String? taskType;
  String? status;
  AssignedUser? assignedUser;

  Task({
    this.id,
    this.title,
    this.lastCleaned,
    this.frequency,
    this.daysPassed,
    this.overdueRatio,
    this.cleanlinessScore,
    this.taskScore,
    this.taskType,
    this.status,
    this.assignedUser,
  });

  factory Task.fromJson(Map<String, dynamic> json) => Task(
    id: json["id"],
    title: json["title"],
    lastCleaned: json["last_cleaned"] == null
        ? null
        : DateTime.parse(json["last_cleaned"]),
    frequency: () {
      final f = json["frequency"];
      if (f is int) return f;
      if (f is String) {
        final lower = f.toLowerCase();
        if (lower == 'daily') return 1;
        if (lower == 'weekly') return 7;
        if (lower == 'monthly') return 30;
        if (lower == 'yearly') return 365;
        return int.tryParse(f);
      }
      return null;
    }(),
    daysPassed: json["days_passed"],
    overdueRatio: (json["overdue_ratio"] as num?)?.toDouble(),
    cleanlinessScore: json["cleanliness_score"],
    taskScore: (json["task_score"] as num?)?.toDouble(),
    taskType: json["task_type"],
    status: json["status"], // ✅ PARSE STATUS
    assignedUser: json["assigned_user"] == null
        ? null
        : (json["assigned_user"] is String
            ? AssignedUser(name: json["assigned_user"])
            : AssignedUser.fromJson(json["assigned_user"] as Map<String, dynamic>)),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "last_cleaned": lastCleaned?.toIso8601String(),
    "frequency": frequency,
    "days_passed": daysPassed,
    "overdue_ratio": overdueRatio,
    "cleanliness_score": cleanlinessScore,
    "task_score": taskScore,
    "task_type": taskType,
    "status": status, // ✅ ADD STATUS TO JSON
    "assigned_user": assignedUser?.toJson(),
  };
}


class AssignedUser {
  int? id;
  String? name;
  String? avatar;

  AssignedUser({
    this.id,
    this.name,
    this.avatar,
  });

  factory AssignedUser.fromRawJson(String str) => AssignedUser.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AssignedUser.fromJson(Map<String, dynamic> json) => AssignedUser(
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





