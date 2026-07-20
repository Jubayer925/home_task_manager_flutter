

// To parse this JSON data, do
//
//     final propertySummaryResponseModel = propertySummaryResponseModelFromJson(jsonString);

import 'dart:convert';

PropertySummaryResponseModel propertySummaryResponseModelFromJson(String str) => PropertySummaryResponseModel.fromJson(json.decode(str));

String propertySummaryResponseModelToJson(PropertySummaryResponseModel data) => json.encode(data.toJson());

class PropertySummaryResponseModel {
  bool? success;
  Data? data;

  PropertySummaryResponseModel({
    this.success,
    this.data,
  });

  factory PropertySummaryResponseModel.fromJson(Map<String, dynamic> json) => PropertySummaryResponseModel(
    success: json["success"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "data": data?.toJson(),
  };
}

class Data {
  int? propertyValue;
  int? equity;
  int? yearlyGrowthPercentage;
  int? yearlyGrowthAmount;
  List<ChartDatum>? chartData;

  Data({
    this.propertyValue,
    this.equity,
    this.yearlyGrowthPercentage,
    this.yearlyGrowthAmount,
    this.chartData,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    propertyValue: json["property_value"],
    equity: json["equity"],
    yearlyGrowthPercentage: json["yearly_growth_percentage"],
    yearlyGrowthAmount: json["yearly_growth_amount"],
    chartData: json["chart_data"] == null ? [] : List<ChartDatum>.from(json["chart_data"]!.map((x) => ChartDatum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "property_value": propertyValue,
    "equity": equity,
    "yearly_growth_percentage": yearlyGrowthPercentage,
    "yearly_growth_amount": yearlyGrowthAmount,
    "chart_data": chartData == null ? [] : List<dynamic>.from(chartData!.map((x) => x.toJson())),
  };
}

class ChartDatum {
  String? month;
  int? value;

  ChartDatum({
    this.month,
    this.value,
  });

  factory ChartDatum.fromJson(Map<String, dynamic> json) => ChartDatum(
    month: json["month"],
    value: json["value"],
  );

  Map<String, dynamic> toJson() => {
    "month": month,
    "value": value,
  };
}
