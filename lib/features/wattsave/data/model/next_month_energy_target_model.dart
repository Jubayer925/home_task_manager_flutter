

import 'dart:convert';

NextMonthEnergyTargetModel nextMonthEnergyTargetModelFromJson(String str) => NextMonthEnergyTargetModel.fromJson(json.decode(str));

String nextMonthEnergyTargetModelToJson(NextMonthEnergyTargetModel data) => json.encode(data.toJson());

class NextMonthEnergyTargetModel {
  String? message;
  String? statusColor;
  CurrentMonthBlackBox? currentMonthBlackBox;
  EditGoalModal? editGoalModal;
  NextMonthTarget? nextMonthTarget;

  NextMonthEnergyTargetModel({
    this.message,
    this.statusColor,
    this.currentMonthBlackBox,
    this.editGoalModal,
    this.nextMonthTarget,
  });

  factory NextMonthEnergyTargetModel.fromJson(Map<String, dynamic> json) => NextMonthEnergyTargetModel(
    message: json["message"],
    statusColor: json["status_color"],
    currentMonthBlackBox: json["current_month_black_box"] == null ? null : CurrentMonthBlackBox.fromJson(json["current_month_black_box"]),
    editGoalModal: json["edit_goal_modal"] == null ? null : EditGoalModal.fromJson(json["edit_goal_modal"]),
    nextMonthTarget: json["next_month_target"] == null ? null : NextMonthTarget.fromJson(json["next_month_target"]),
  );

  Map<String, dynamic> toJson() => {
    "message": message,
    "status_color": statusColor,
    "current_month_black_box": currentMonthBlackBox?.toJson(),
    "edit_goal_modal": editGoalModal?.toJson(),
    "next_month_target": nextMonthTarget?.toJson(),
  };
}

class CurrentMonthBlackBox {
  String? title;
  String? label;
  double? usage;
  String? unit;

  CurrentMonthBlackBox({
    this.title,
    this.label,
    this.usage,
    this.unit,
  });

  factory CurrentMonthBlackBox.fromJson(Map<String, dynamic> json) => CurrentMonthBlackBox(
    title: json["title"],
    label: json["label"],
    usage: json["usage"] != null ? double.tryParse(json["usage"].toString()) : null,
    unit: json["unit"],
  );

  Map<String, dynamic> toJson() => {
    "title": title,
    "label": label,
    "usage": usage,
    "unit": unit,
  };
}

class EditGoalModal {
  double? systemEstimation;
  double? userSavedCustomGoal;
  String? unit;

  EditGoalModal({
    this.systemEstimation,
    this.userSavedCustomGoal,
    this.unit,
  });

  factory EditGoalModal.fromJson(Map<String, dynamic> json) => EditGoalModal(
    systemEstimation: json["system_estimation"] != null ? double.tryParse(json["system_estimation"].toString()) : null,
    userSavedCustomGoal: json["user_saved_custom_goal"] != null ? double.tryParse(json["user_saved_custom_goal"].toString()) : null,
    unit: json["unit"],
  );

  Map<String, dynamic> toJson() => {
    "system_estimation": systemEstimation,
    "user_saved_custom_goal": userSavedCustomGoal,
    "unit": unit,
  };
}

class NextMonthTarget {
  String? label;
  double? usage;   /// ✅ FIXED (double instead of int)
  String? unit;
  double? cost;
  String? currency;
  bool? isCustomGoal;

  NextMonthTarget({
    this.label,
    this.usage,
    this.unit,
    this.cost,
    this.currency,
    this.isCustomGoal,
  });

  factory NextMonthTarget.fromJson(Map<String, dynamic> json) =>
      NextMonthTarget(
        label: json["label"],
        usage: json["usage"] != null ? double.tryParse(json["usage"].toString()) : null,
        unit: json["unit"],
        cost: json["cost"] != null ? double.tryParse(json["cost"].toString()) : null,
        currency: json["currency"],
        isCustomGoal: json["is_custom_goal"],
      );

  Map<String, dynamic> toJson() => {
    "label": label,
    "usage": usage,
    "unit": unit,
    "cost": cost,
    "currency": currency,
    "is_custom_goal": isCustomGoal,
  };
}


// class NextMonthTarget {
//   int? usage;
//   String? unit;
//   double? cost;
//   String? currency;
//
//   NextMonthTarget({
//     this.usage,
//     this.unit,
//     this.cost,
//     this.currency,
//   });
//
//   factory NextMonthTarget.fromJson(Map<String, dynamic> json) => NextMonthTarget(
//     usage: json["usage"],
//     unit: json["unit"],
//     cost: (json["cost"] as num?)?.toDouble(),
//     currency: json["currency"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "usage": usage,
//     "unit": unit,
//     "cost": cost,
//     "currency": currency,
//   };
// }
