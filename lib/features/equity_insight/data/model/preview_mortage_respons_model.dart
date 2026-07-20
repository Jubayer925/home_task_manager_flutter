


// To parse this JSON data, do
//
//     final previewMortageResponseModel = previewMortageResponseModelFromJson(jsonString);

import 'dart:convert';

PreviewMortageResponseModel previewMortageResponseModelFromJson(String str) => PreviewMortageResponseModel.fromJson(json.decode(str));

String previewMortageResponseModelToJson(PreviewMortageResponseModel data) => json.encode(data.toJson());

class PreviewMortageResponseModel {
  bool? success;
  Data? data;

  PreviewMortageResponseModel({
    this.success,
    this.data,
  });

  factory PreviewMortageResponseModel.fromJson(Map<String, dynamic> json) => PreviewMortageResponseModel(
    success: json["success"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "data": data?.toJson(),
  };
}

class Data {
  int? id;
  int? userId;
  int? loanAmount;
  int? totalTerm;
  int? fixedTerm;
  int? interestRate;
  int? postInterestRate;
  DateTime? startDate;
  int? propertyValuation;
  DateTime? createdAt;
  DateTime? updatedAt;

  Data({
    this.id,
    this.userId,
    this.loanAmount,
    this.totalTerm,
    this.fixedTerm,
    this.interestRate,
    this.postInterestRate,
    this.startDate,
    this.propertyValuation,
    this.createdAt,
    this.updatedAt,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: json["id"],
    userId: json["user_id"],
    loanAmount: json["loan_amount"],
    totalTerm: json["total_term"],
    fixedTerm: json["fixed_term"],
    interestRate: json["interest_rate"],
    postInterestRate: json["post_interest_rate"],
    startDate: json["start_date"] == null ? null : DateTime.parse(json["start_date"]),
    propertyValuation: json["property_valuation"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_id": userId,
    "loan_amount": loanAmount,
    "total_term": totalTerm,
    "fixed_term": fixedTerm,
    "interest_rate": interestRate,
    "post_interest_rate": postInterestRate,
    "start_date": "${startDate!.year.toString().padLeft(4, '0')}-${startDate!.month.toString().padLeft(2, '0')}-${startDate!.day.toString().padLeft(2, '0')}",
    "property_valuation": propertyValuation,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}
