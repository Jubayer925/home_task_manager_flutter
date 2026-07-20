import 'dart:convert';

UpcomingTaskModel upcomingTaskModelFromJson(String str) =>
    UpcomingTaskModel.fromJson(json.decode(str));

String upcomingTaskModelToJson(UpcomingTaskModel data) => json.encode(data.toJson());

class UpcomingTaskModel {
  bool? success;
  String? message;
  Data? data;
  int? code;

  UpcomingTaskModel({
    this.success,
    this.message,
    this.data,
    this.code,
  });

  factory UpcomingTaskModel.fromJson(Map<String, dynamic> json) =>
      UpcomingTaskModel(
        success: json["success"],
        message: json["message"],
        data: (json["data"] != null && json["data"] is Map<String, dynamic>)
            ? Data.fromJson(json["data"])
            : null,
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
  Map<String, List<DayData>>? months;

  Data({this.months});

  factory Data.fromJson(Map<String, dynamic> json) {
    final Map<String, List<DayData>> temp = {};

    json.forEach((key, value) {
      temp[key] = List<DayData>.from(
        (value as List).map((x) => DayData.fromJson(x)),
      );
    });

    return Data(months: temp);
  }

  Map<String, dynamic> toJson() => months!;
}

class DayData {
  String? dayName;
  String? day;
  DateTime? fullDate;
  List<Task>? tasks;

  DayData({
    this.dayName,
    this.day,
    this.fullDate,
    this.tasks,
  });

  factory DayData.fromJson(Map<String, dynamic> json) => DayData(
    dayName: json["day_name"],
    day: json["day"],
    fullDate: json["full_date"] == null
        ? null
        : DateTime.parse(json["full_date"]),
    tasks: json["tasks"] == null
        ? []
        : List<Task>.from(
        json["tasks"].map((x) => Task.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "day_name": dayName,
    "day": day,
    "full_date": fullDate?.toIso8601String(),
    "tasks": tasks == null
        ? []
        : List<dynamic>.from(tasks!.map((x) => x.toJson())),
  };
}

class Task {
  int? id;
  String? title;
  dynamic color;
  AssignedBy? assignedBy;

  Task({
    this.id,
    this.title,
    this.color,
    this.assignedBy,
  });

  factory Task.fromJson(Map<String, dynamic> json) => Task(
    id: json["id"],
    title: json["title"],
    color: json["color"],
    assignedBy: json["assigned_by"] == null
        ? null
        : AssignedBy.fromJson(json["assigned_by"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "color": color,
    "assigned_by": assignedBy?.toJson(),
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