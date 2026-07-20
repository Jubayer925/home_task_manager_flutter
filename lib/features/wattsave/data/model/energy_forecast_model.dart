
import 'dart:convert';

EnergyForcastModel energyForcastModelFromJson(String str) => EnergyForcastModel.fromJson(json.decode(str));

String energyForcastModelToJson(EnergyForcastModel data) => json.encode(data.toJson());

class EnergyForcastModel {
  List<String>? labels;
  List<int>? actual;
  List<double>? predicted;

  EnergyForcastModel({
    this.labels,
    this.actual,
    this.predicted,
  });

  factory EnergyForcastModel.fromJson(Map<String, dynamic> json) => EnergyForcastModel(
    labels: json["labels"] == null ? [] : List<String>.from(json["labels"]!.map((x) => x)),
    actual: json["actual"] == null ? [] : List<int>.from(json["actual"]!.map((x) => x)),
    predicted: json["predicted"] == null ? [] : List<double>.from(json["predicted"]!.map((x) => x?.toDouble())),
  );

  Map<String, dynamic> toJson() => {
    "labels": labels == null ? [] : List<dynamic>.from(labels!.map((x) => x)),
    "actual": actual == null ? [] : List<dynamic>.from(actual!.map((x) => x)),
    "predicted": predicted == null ? [] : List<dynamic>.from(predicted!.map((x) => x)),
  };
}
