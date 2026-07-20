

// To parse this JSON data, do
//
//     final lastMonthEnergyTargetModel = lastMonthEnergyTargetModelFromJson(jsonString);

// import 'dart:convert';
//
// LastMonthEnergyTargetModel lastMonthEnergyTargetModelFromJson(String str) => LastMonthEnergyTargetModel.fromJson(json.decode(str));
//
// String lastMonthEnergyTargetModelToJson(LastMonthEnergyTargetModel data) => json.encode(data.toJson());
//
// class LastMonthEnergyTargetModel {
//   bool? success;
//   String? message;
//   Data? data;
//   int? code;
//
//   LastMonthEnergyTargetModel({
//     this.success,
//     this.message,
//     this.data,
//     this.code,
//   });
//
//   factory LastMonthEnergyTargetModel.fromJson(Map<String, dynamic> json) => LastMonthEnergyTargetModel(
//     success: json["success"],
//     message: json["message"],
//     data: json["data"] == null ? null : Data.fromJson(json["data"]),
//     code: json["code"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "success": success,
//     "message": message,
//     "data": data?.toJson(),
//     "code": code,
//   };
// }
//
// class Data {
//   Electricity? electricity;
//   Electricity? gas;
//
//   Data({
//     this.electricity,
//     this.gas,
//   });
//
//   factory Data.fromJson(Map<String, dynamic> json) => Data(
//     electricity: json["electricity"] == null ? null : Electricity.fromJson(json["electricity"]),
//     gas: json["gas"] == null ? null : Electricity.fromJson(json["gas"]),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "electricity": electricity?.toJson(),
//     "gas": gas?.toJson(),
//   };
// }
//
// class Electricity {
//   int? id;
//   int? userId;
//   String? type;
//   double? rate;
//   double? charge;
//   double? usage;
//   DateTime? createdAt;
//   DateTime? updatedAt;
//
//   Electricity({
//     this.id,
//     this.userId,
//     this.type,
//     this.rate,
//     this.charge,
//     this.usage,
//     this.createdAt,
//     this.updatedAt,
//   });
//
//   factory Electricity.fromJson(Map<String, dynamic> json) => Electricity(
//     id: json["id"],
//     userId: json["user_id"],
//     type: json["type"],
//     rate: (json["rate"] as num?)?.toDouble(),
//     charge: (json["charge"] as num?)?.toDouble(),
//     usage: (json["usage"] as num?)?.toDouble(),
//     createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
//     updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "user_id": userId,
//     "type": type,
//     "rate": rate,
//     "charge": charge,
//     "usage": usage,
//     "created_at": createdAt?.toIso8601String(),
//     "updated_at": updatedAt?.toIso8601String(),
//   };
// }




import 'dart:convert';

LastMonthEnergyTargetModel lastMonthEnergyTargetModelFromJson(String str) =>
    LastMonthEnergyTargetModel.fromJson(json.decode(str));

String lastMonthEnergyTargetModelToJson(LastMonthEnergyTargetModel data) =>
    json.encode(data.toJson());

class LastMonthEnergyTargetModel {
  String? status;
  LastMonthEnergyTargetData? data;

  LastMonthEnergyTargetModel({
    this.status,
    this.data,
  });

  factory LastMonthEnergyTargetModel.fromJson(Map<String, dynamic> json) =>
      LastMonthEnergyTargetModel(
        status: json["status"],
        data: json["data"] == null
            ? null
            : LastMonthEnergyTargetData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "data": data?.toJson(),
  };
}

class LastMonthEnergyTargetData {
  EnergyTarget? electricity;
  EnergyTarget? gas;

  LastMonthEnergyTargetData({
    this.electricity,
    this.gas,
  });

  factory LastMonthEnergyTargetData.fromJson(Map<String, dynamic> json) =>
      LastMonthEnergyTargetData(
        electricity: json["electricity"] == null
            ? null
            : EnergyTarget.fromJson(json["electricity"]),
        gas: json["gas"] == null
            ? null
            : EnergyTarget.fromJson(json["gas"]),
      );

  Map<String, dynamic> toJson() => {
    "electricity": electricity?.toJson(),
    "gas": gas?.toJson(),
  };
}

class EnergyTarget {
  int? id;
  int? userId;
  String? monthName;
  int? year;
  String? utilityType;
  double? unitRate;
  double? standingCharge;
  double? actualUsage;
  double? predictedUsage;
  double? variance;
  DateTime? createdAt;
  DateTime? updatedAt;

  EnergyTarget({
    this.id,
    this.userId,
    this.monthName,
    this.year,
    this.utilityType,
    this.unitRate,
    this.standingCharge,
    this.actualUsage,
    this.predictedUsage,
    this.variance,
    this.createdAt,
    this.updatedAt,
  });

  factory EnergyTarget.fromJson(Map<String, dynamic> json) => EnergyTarget(
    id: json["id"],
    userId: json["user_id"],
    monthName: json["month_name"],
    year: json["year"],
    utilityType: json["utility_type"],
    unitRate: double.tryParse(json["unit_rate"].toString()),
    standingCharge: double.tryParse(json["standing_charge"].toString()),
    actualUsage: double.tryParse(json["actual_usage"].toString()),
    predictedUsage: double.tryParse(json["predicted_usage"].toString()),
    variance: double.tryParse(json["variance"].toString()),
    createdAt: json["created_at"] == null
        ? null
        : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null
        ? null
        : DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_id": userId,
    "month_name": monthName,
    "year": year,
    "utility_type": utilityType,
    "unit_rate": unitRate,
    "standing_charge": standingCharge,
    "actual_usage": actualUsage,
    "predicted_usage": predictedUsage,
    "variance": variance,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}

