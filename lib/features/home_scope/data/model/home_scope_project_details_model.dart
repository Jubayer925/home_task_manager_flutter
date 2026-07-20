






// To parse this JSON data, do
//
//     final homeScopeProjectDetailsModel = homeScopeProjectDetailsModelFromJson(jsonString);

// To parse this JSON data, do
//
//     final homeScopeProjectDetailsModel = homeScopeProjectDetailsModelFromJson(jsonString);

import 'dart:convert';

HomeScopeProjectDetailsModel homeScopeProjectDetailsModelFromJson(String str) => HomeScopeProjectDetailsModel.fromJson(json.decode(str));

String homeScopeProjectDetailsModelToJson(HomeScopeProjectDetailsModel data) => json.encode(data.toJson());

class HomeScopeProjectDetailsModel {
  bool? success;
  String? message;
  ProjectData? data;
  int? code;

  HomeScopeProjectDetailsModel({
    this.success,
    this.message,
    this.data,
    this.code,
  });

  factory HomeScopeProjectDetailsModel.fromJson(Map<String, dynamic> json) => HomeScopeProjectDetailsModel(
    success: json["success"],
    message: json["message"],
    data: json["data"] == null ? null : ProjectData.fromJson(json["data"]),
    code: json["code"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data?.toJson(),
    "code": code,
  };
}


class ProjectData {
  int? id;
  String? title;
  Timeline? timeline;
  List<Task>? tasks;
  List<Material>? materials;
  List<Milestone>? milestones;
  Budget? budget;

  ProjectData({
    this.id,
    this.title,
    this.timeline,
    this.tasks,
    this.materials,
    this.milestones,
    this.budget,
  });

  factory ProjectData.fromJson(Map<String, dynamic> json) => ProjectData(
    id: json["id"],
    title: json["title"],
    timeline:
    json["timeline"] == null ? null : Timeline.fromJson(json["timeline"]),
    tasks: json["tasks"] == null
        ? []
        : List<Task>.from(
        json["tasks"].map((x) => Task.fromJson(x))),
    materials: json["materials"] == null
        ? []
        : List<Material>.from(
        json["materials"].map((x) => Material.fromJson(x))),
    milestones: json["milestones"] == null
        ? []
        : List<Milestone>.from(
        json["milestones"].map((x) => Milestone.fromJson(x))),
    budget:
    json["budget"] == null ? null : Budget.fromJson(json["budget"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "timeline": timeline?.toJson(),
    "tasks": tasks == null
        ? []
        : List<dynamic>.from(tasks!.map((x) => x.toJson())),
    "materials": materials == null
        ? []
        : List<dynamic>.from(materials!.map((x) => x.toJson())),
    "milestones": milestones == null
        ? []
        : List<dynamic>.from(milestones!.map((x) => x.toJson())),
    "budget": budget?.toJson(),
  };

  /// ✅ copyWith (used for instant UI update)
  ProjectData copyWith({
    int? id,
    String? title,
    Timeline? timeline,
    List<Task>? tasks,
    List<Material>? materials,
    List<Milestone>? milestones,
    Budget? budget,
  }) {
    return ProjectData(
      id: id ?? this.id,
      title: title ?? this.title,
      timeline: timeline ?? this.timeline,
      tasks: tasks ?? this.tasks,
      materials: materials ?? this.materials,
      milestones: milestones ?? this.milestones,
      budget: budget ?? this.budget,
    );
  }
}



class Budget {
  dynamic budgetGoal;
  dynamic spent;
  dynamic remaining;

  Budget({
    this.budgetGoal,
    this.spent,
    this.remaining,
  });

  factory Budget.fromJson(Map<String, dynamic> json) => Budget(
    budgetGoal: json["budget_goal"],
    spent: json["spent"],
    remaining: json["remaining"],
  );

  Map<String, dynamic> toJson() => {
    "budget_goal": budgetGoal,
    "spent": spent,
    "remaining": remaining,
  };
}

class Material {
  int? id;
  dynamic homeId;
  String? materialName;
  String? description;
  dynamic cost;
  dynamic status;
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
    createdAt: json["created_at"] == null
        ? null
        : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null
        ? null
        : DateTime.parse(json["updated_at"]),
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

  /// 🔥 COPY WITH
  Material copyWith({
    int? id,
    int? homeId,
    String? materialName,
    String? description,
    int? cost,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Material(
      id: id ?? this.id,
      homeId: homeId ?? this.homeId,
      materialName: materialName ?? this.materialName,
      description: description ?? this.description,
      cost: cost ?? this.cost,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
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
    startDate: json["start_date"] == null
        ? null
        : DateTime.parse(json["start_date"]),
    endDate: json["end_date"] == null
        ? null
        : DateTime.parse(json["end_date"]),
    cost: json["cost"],
    status: json["status"],
    createdAt: json["created_at"] == null
        ? null
        : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null
        ? null
        : DateTime.parse(json["updated_at"]),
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

  /// COPY WITH (Instant UI Update)
  Task copyWith({
    int? id,
    int? homeId,
    String? taskName,
    String? type,
    String? description,
    DateTime? startDate,
    DateTime? endDate,
    int? cost,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Task(
      id: id ?? this.id,
      homeId: homeId ?? this.homeId,
      taskName: taskName ?? this.taskName,
      type: type ?? this.type,
      description: description ?? this.description,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      cost: cost ?? this.cost,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}




class Timeline {
  DateTime? startDate;
  DateTime? endDate;
  dynamic completionPercentage;
  String? projectStatus;

  Timeline({
    this.startDate,
    this.endDate,
    this.completionPercentage,
    this.projectStatus,
  });

  factory Timeline.fromJson(Map<String, dynamic> json) => Timeline(
    startDate: json["start_date"] == null ? null : DateTime.parse(json["start_date"]),
    endDate: json["end_date"] == null ? null : DateTime.parse(json["end_date"]),
    completionPercentage: json["completion_percentage"],
    projectStatus: json["project_status"],
  );

  Map<String, dynamic> toJson() => {
    "start_date": startDate?.toIso8601String(),
    "end_date": endDate?.toIso8601String(),
    "completion_percentage": completionPercentage,
    "project_status": projectStatus,
  };
}








