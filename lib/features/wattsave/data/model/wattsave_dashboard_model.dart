// To parse this JSON data, do
//
//     final wattSaveDashboardModel = wattSaveDashboardModelFromJson(jsonString);

import 'dart:convert';

WattSaveDashboardModel wattSaveDashboardModelFromJson(String str) => WattSaveDashboardModel.fromJson(json.decode(str));

String wattSaveDashboardModelToJson(WattSaveDashboardModel data) => json.encode(data.toJson());

class WattSaveDashboardModel {
  String? status;
  Data? data;

  WattSaveDashboardModel({
    this.status,
    this.data,
  });

  factory WattSaveDashboardModel.fromJson(Map<String, dynamic> json) => WattSaveDashboardModel(
    status: json["status"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "data": data?.toJson(),
  };
}

class Data {
  UsageCard? usageCard;
  CostCard? costCard;
  EnergyTargetCard? energyTargetCard;

  Data({
    this.usageCard,
    this.costCard,
    this.energyTargetCard,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    usageCard: json["usage_card"] == null ? null : UsageCard.fromJson(json["usage_card"]),
    costCard: json["cost_card"] == null ? null : CostCard.fromJson(json["cost_card"]),
    energyTargetCard: json["energy_target_card"] == null ? null : EnergyTargetCard.fromJson(json["energy_target_card"]),
  );

  Map<String, dynamic> toJson() => {
    "usage_card": usageCard?.toJson(),
    "cost_card": costCard?.toJson(),
    "energy_target_card": energyTargetCard?.toJson(),
  };
}

class CostCard {
  String? value;
  String? percentage;
  bool? isHigher;
  String? comparisonMonth;
  List<double>? sparklineTrend;

  CostCard({
    this.value,
    this.percentage,
    this.isHigher,
    this.comparisonMonth,
    this.sparklineTrend,
  });

  factory CostCard.fromJson(Map<String, dynamic> json) => CostCard(
    value: json["value"],
    percentage: json["percentage"],
    isHigher: json["is_higher"],
    comparisonMonth: json["comparison_month"],
    sparklineTrend: json["sparkline_trend"] == null ? [] : List<double>.from(json["sparkline_trend"]!.map((x) => x?.toDouble())),
  );

  Map<String, dynamic> toJson() => {
    "value": value,
    "percentage": percentage,
    "is_higher": isHigher,
    "comparison_month": comparisonMonth,
    "sparkline_trend": sparklineTrend == null ? [] : List<dynamic>.from(sparklineTrend!.map((x) => x)),
  };
}

class EnergyTargetCard {
  String? statusColor;
  String? message;
  String? target;
  String? targetCost;
  String? systemEstimate;
  String? targetMonthYear;

  EnergyTargetCard({
    this.statusColor,
    this.message,
    this.target,
    this.targetCost,
    this.systemEstimate,
    this.targetMonthYear,
  });

  factory EnergyTargetCard.fromJson(Map<String, dynamic> json) => EnergyTargetCard(
    statusColor: json["status_color"],
    message: json["message"],
    target: json["target"],
    targetCost: json["target_cost"],
    systemEstimate: json["system_estimate"],
    targetMonthYear: json["target_month_year"],
  );

  Map<String, dynamic> toJson() => {
    "status_color": statusColor,
    "message": message,
    "target": target,
    "target_cost": targetCost,
    "system_estimate": systemEstimate,
    "target_month_year": targetMonthYear,
  };
}

class UsageCard {
  String? value;
  String? percentage;
  bool? isHigher;
  String? comparisonMonth;
  List<num>? sparklineTrend;

  UsageCard({
    this.value,
    this.percentage,
    this.isHigher,
    this.comparisonMonth,
    this.sparklineTrend,
  });

  factory UsageCard.fromJson(Map<String, dynamic> json) => UsageCard(
    value: json["value"],
    percentage: json["percentage"],
    isHigher: json["is_higher"],
    comparisonMonth: json["comparison_month"],
    sparklineTrend: json["sparkline_trend"] == null
        ? []
        : List<num>.from(
      json["sparkline_trend"].map(
            (e) => num.tryParse(e.toString()) ?? 0,
      ),
    ),

    // sparklineTrend: json["sparkline_trend"] == null
    //     ? []
    //     : List<num>.from(json["sparkline_trend"]),
  );

  Map<String, dynamic> toJson() => {
    "value": value,
    "percentage": percentage,
    "is_higher": isHigher,
    "comparison_month": comparisonMonth,
    "sparkline_trend": sparklineTrend == null ? [] : List<dynamic>.from(sparklineTrend!.map((x) => x)),
  };
}
