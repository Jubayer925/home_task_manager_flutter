

import 'dart:convert';

class BudgetOverviewModel {
  bool success;
  String message;
  Data data;
  int code;

  BudgetOverviewModel({
    required this.success,
    required this.message,
    required this.data,
    required this.code,
  });

  factory BudgetOverviewModel.fromRawJson(String str) => BudgetOverviewModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory BudgetOverviewModel.fromJson(Map<String, dynamic> json) => BudgetOverviewModel(
    success: json["success"],
    message: json["message"],
    data: Data.fromJson(json["data"]),
    code: json["code"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data.toJson(),
    "code": code,
  };
}

class Data {
  String totalBudget;
  int totalSpent;
  int budgetUsagePercentage;
  int completionPercentage;

  Data({
    required this.totalBudget,
    required this.totalSpent,
    required this.budgetUsagePercentage,
    required this.completionPercentage,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    totalBudget: json["total_budget"]?.toString() ?? "0",
    totalSpent: json["total_spent"] is int ? json["total_spent"] : (json["total_spent"] as num?)?.toInt() ?? 0,
    budgetUsagePercentage: json["budget_usage_percentage"] is int ? json["budget_usage_percentage"] : (json["budget_usage_percentage"] as num?)?.toInt() ?? 0,
    completionPercentage: json["completion_percentage"] is int ? json["completion_percentage"] : (json["completion_percentage"] as num?)?.toInt() ?? 0,
  );

  Map<String, dynamic> toJson() => {
    "total_budget": totalBudget,
    "total_spent": totalSpent,
    "budget_usage_percentage": budgetUsagePercentage,
    "completion_percentage": completionPercentage,
  };
}
