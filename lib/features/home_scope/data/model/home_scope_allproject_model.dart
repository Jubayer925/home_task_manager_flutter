

import 'dart:convert';


HomeScopeAllProjectModel homeScopeAllProjectModelFromJson(String str) => HomeScopeAllProjectModel.fromJson(json.decode(str));

String homeScopeAllProjectModelToJson(HomeScopeAllProjectModel data) => json.encode(data.toJson());

class HomeScopeAllProjectModel {
  bool? success;
  String? message;
  List<AllProjectData>? data;
  int? code;

  HomeScopeAllProjectModel({
    this.success,
    this.message,
    this.data,
    this.code,
  });

  factory HomeScopeAllProjectModel.fromJson(Map<String, dynamic> json) => HomeScopeAllProjectModel(
    success: json["success"],
    message: json["message"],
    data: json["data"] == null ? [] : List<AllProjectData>.from(json["data"]!.map((x) => AllProjectData.fromJson(x))),
    code: json["code"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "code": code,
  };
}

class AllProjectData {
  dynamic id;
  String? title;
  DateTime? startDate;
  DateTime? endDate;
  List<Task>? tasks;
  List<Milestone>? milestones;
  List<Material>? materials;
  dynamic budgetGoal;
  dynamic totalSpent;
  dynamic completionPercentage;
  String? projectStatus;

  AllProjectData({
    this.id,
    this.title,
    this.startDate,
    this.endDate,
    this.tasks,
    this.milestones,
    this.materials,
    this.budgetGoal,
    this.totalSpent,
    this.completionPercentage,
    this.projectStatus,
  });

  factory AllProjectData.fromJson(Map<String, dynamic> json) => AllProjectData(
    id: json["id"],
    title: json["title"],
    startDate: json["start_date"] == null ? null : DateTime.parse(json["start_date"]),
    endDate: json["end_date"] == null ? null : DateTime.parse(json["end_date"]),
    tasks: json["tasks"] == null ? [] : List<Task>.from(json["tasks"]!.map((x) => Task.fromJson(x))),
    milestones: json["milestones"] == null ? [] : List<Milestone>.from(json["milestones"]!.map((x) => Milestone.fromJson(x))),
    materials: json["materials"] == null ? [] : List<Material>.from(json["materials"]!.map((x) => Material.fromJson(x))),
    budgetGoal: json["budget_goal"],
    totalSpent: json["total_spent"],
    completionPercentage: json["completion_percentage"],
    projectStatus: json["project_status"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "start_date": startDate?.toIso8601String(),
    "end_date": endDate?.toIso8601String(),
    "tasks": tasks == null ? [] : List<dynamic>.from(tasks!.map((x) => x.toJson())),
    "milestones": milestones == null ? [] : List<dynamic>.from(milestones!.map((x) => x.toJson())),
    "materials": materials == null ? [] : List<dynamic>.from(materials!.map((x) => x.toJson())),
    "budget_goal": budgetGoal,
    "total_spent": totalSpent,
    "completion_percentage": completionPercentage,
    "project_status": projectStatus,
  };
}

class Material {
  int? id;
  int? homeId;
  String? materialName;
  String? description;
  int? cost;
  String? status;
  DateTime? createdAt;
  DateTime? updatedAt;

  Material({
    this.id,
    this.homeId,
    this.materialName,
    this.description,
    this.cost,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory Material.fromJson(Map<String, dynamic> json) => Material(
    id: json["id"],
    homeId: json["home_id"],
    materialName: json["material_name"],
    description: json["description"],
    cost: json["cost"],
    status: json["status"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "home_id": homeId,
    "material_name": materialName,
    "description": description,
    "cost": cost,
    "status": status,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}

class Milestone {
  int? id;
  int? homeId;
  dynamic milestoneName;
  String? description;
  DateTime? date;
  DateTime? createdAt;
  DateTime? updatedAt;

  Milestone({
    this.id,
    this.homeId,
    this.milestoneName,
    this.description,
    this.date,
    this.createdAt,
    this.updatedAt,
  });

  factory Milestone.fromJson(Map<String, dynamic> json) => Milestone(
    id: json["id"],
    homeId: json["home_id"],
    milestoneName: json["milestone_name"],
    description: json["description"],
    date: json["date"] == null ? null : DateTime.parse(json["date"]),
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "home_id": homeId,
    "milestone_name": milestoneName,
    "description": description,
    "date": "${date!.year.toString().padLeft(4, '0')}-${date!.month.toString().padLeft(2, '0')}-${date!.day.toString().padLeft(2, '0')}",
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}

class Task {
  int? id;
  int? homeId;
  String? taskName;
  String? type;
  String? description;
  DateTime? startDate;
  DateTime? endDate;
  int? cost;
  String? status;
  DateTime? createdAt;
  DateTime? updatedAt;

  Task({
    this.id,
    this.homeId,
    this.taskName,
    this.type,
    this.description,
    this.startDate,
    this.endDate,
    this.cost,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory Task.fromJson(Map<String, dynamic> json) => Task(
    id: json["id"],
    homeId: json["home_id"],
    taskName: json["task_name"],
    type: json["type"],
    description: json["description"],
    startDate: json["start_date"] == null ? null : DateTime.parse(json["start_date"]),
    endDate: json["end_date"] == null ? null : DateTime.parse(json["end_date"]),
    cost: json["cost"],
    status: json["status"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "home_id": homeId,
    "task_name": taskName,
    "type": type,
    "description": description,
    "start_date": startDate?.toIso8601String(),
    "end_date": endDate?.toIso8601String(),
    "cost": cost,
    "status": status,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}




