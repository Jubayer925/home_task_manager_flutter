


import 'dart:convert';

// To parse this JSON data, do
//
//     final energyGraphResponseModel = energyGraphResponseModelFromJson(jsonString);


EnergyGraphResponseModel energyGraphResponseModelFromJson(String str) => EnergyGraphResponseModel.fromJson(json.decode(str));

String energyGraphResponseModelToJson(EnergyGraphResponseModel data) => json.encode(data.toJson());

class EnergyGraphResponseModel {
  bool? success;
  String? message;
  Data? data;
  int? code;

  EnergyGraphResponseModel({
    this.success,
    this.message,
    this.data,
    this.code,
  });

  factory EnergyGraphResponseModel.fromJson(Map<String, dynamic> json) => EnergyGraphResponseModel(
    success: json["success"],
    message: json["message"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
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
  String? range;
  List<String>? months;
  Series? series;

  Data({
    this.range,
    this.months,
    this.series,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    range: json["range"],
    months: json["months"] == null ? [] : List<String>.from(json["months"]!.map((x) => x)),
    series: json["series"] == null ? null : Series.fromJson(json["series"]),
  );

  Map<String, dynamic> toJson() => {
    "range": range,
    "months": months == null ? [] : List<dynamic>.from(months!.map((x) => x)),
    "series": series?.toJson(),
  };
}

class Series {
  ElectricityConsumption? electricityConsumption;
  ElectricityConsumption? gasConsumption;
  ElectricityConsumption? electricityCost;
  ElectricityConsumption? gasCost;

  Series({
    this.electricityConsumption,
    this.gasConsumption,
    this.electricityCost,
    this.gasCost,
  });

  factory Series.fromJson(Map<String, dynamic> json) => Series(
    electricityConsumption: json["electricity_consumption"] == null ? null : ElectricityConsumption.fromJson(json["electricity_consumption"]),
    gasConsumption: json["gas_consumption"] == null ? null : ElectricityConsumption.fromJson(json["gas_consumption"]),
    electricityCost: json["electricity_cost"] == null ? null : ElectricityConsumption.fromJson(json["electricity_cost"]),
    gasCost: json["gas_cost"] == null ? null : ElectricityConsumption.fromJson(json["gas_cost"]),
  );

  Map<String, dynamic> toJson() => {
    "electricity_consumption": electricityConsumption?.toJson(),
    "gas_consumption": gasConsumption?.toJson(),
    "electricity_cost": electricityCost?.toJson(),
    "gas_cost": gasCost?.toJson(),
  };
}

class ElectricityConsumption {
  String? unit;
  List<double>? values;

  ElectricityConsumption({
    this.unit,
    this.values,
  });

  factory ElectricityConsumption.fromJson(Map<String, dynamic> json) => ElectricityConsumption(
    unit: json["unit"],
    values: json["values"] == null ? [] : List<double>.from(json["values"]!.map((x) => x?.toDouble())),
  );

  Map<String, dynamic> toJson() => {
    "unit": unit,
    "values": values == null ? [] : List<dynamic>.from(values!.map((x) => x)),
  };
}


