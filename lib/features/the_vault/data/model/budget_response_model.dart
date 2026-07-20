


// To parse this JSON data, do
//
//     final budgetResponsemodel = budgetResponsemodelFromJson(jsonString);

import 'dart:convert';

BudgetResponseModel budgetResponsemodelFromJson(String str) => BudgetResponseModel.fromJson(json.decode(str));

String budgetResponsemodelToJson(BudgetResponseModel data) => json.encode(data.toJson());

class BudgetResponseModel {
  bool? success;
  String? message;
  BudgetData? data;
  int? code;

  BudgetResponseModel({
    this.success,
    this.message,
    this.data,
    this.code,
  });

  factory BudgetResponseModel.fromJson(Map<String, dynamic> json) => BudgetResponseModel(
    success: json["success"],
    message: json["message"],
    data: json["data"] == null ? null : BudgetData.fromJson(json["data"]),
    code: json["code"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data?.toJson(),
    "code": code,
  };
}

class BudgetData {
  List<Budget>? budget;

  BudgetData({
    this.budget,
  });

  factory BudgetData.fromJson(Map<String, dynamic> json) => BudgetData(
    budget: json["budget"] == null ? [] : List<Budget>.from(json["budget"]!.map((x) => Budget.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "budget": budget == null ? [] : List<dynamic>.from(budget!.map((x) => x.toJson())),
  };
}

class Budget {
  int? id;
  int? userId;
  String? goal;
  dynamic savings;
  dynamic target;
  DateTime? targetDate;
  DateTime? createdAt;
  DateTime? updatedAt;

  Budget({
    this.id,
    this.userId,
    this.goal,
    this.savings,
    this.target,
    this.targetDate,
    this.createdAt,
    this.updatedAt,
  });

  factory Budget.fromJson(Map<String, dynamic> json) => Budget(
    id: json["id"],
    userId: json["user_id"],
    goal: json["goal"],
    savings: json["savings"],
    target: json["target"],
    targetDate: json["target_date"] == null ? null : DateTime.parse(json["target_date"]),
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_id": userId,
    "goal": goal,
    "savings": savings,
    "target": target,
    "target_date": "${targetDate!.year.toString().padLeft(4, '0')}-${targetDate!.month.toString().padLeft(2, '0')}-${targetDate!.day.toString().padLeft(2, '0')}",
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}
