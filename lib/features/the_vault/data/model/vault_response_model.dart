

import 'dart:convert';

// VaultResponseModel vaultResponseModelFromJson(String str) => VaultResponseModel.fromJson(json.decode(str));
//
// String vaultResponseModelToJson(VaultResponseModel data) => json.encode(data.toJson());
//
// class VaultResponseModel {
//   bool? success;
//   String? message;
//   List<DocumentationModel>? data;
//   int? code;
//
//   VaultResponseModel({
//     this.success,
//     this.message,
//     this.data,
//     this.code,
//   });
//
//   factory VaultResponseModel.fromJson(Map<String, dynamic> json) => VaultResponseModel(
//     success: json["success"],
//     message: json["message"],
//     data: json["data"] == null ? [] : List<DocumentationModel>.from(json["data"]!.map((x) => DocumentationModel.fromJson(x))),
//     code: json["code"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "success": success,
//     "message": message,
//     "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
//     "code": code,
//   };
// }
//
// class DocumentationModel {
//   int? id;
//   String? name;
//   String? status;
//   String? expirationDate;
//   int? remainingDays;
//   dynamic coverage;
//   String? type;
//   String? path;
//
//   DocumentationModel({
//     this.id,
//     this.name,
//     this.status,
//     this.expirationDate,
//     this.remainingDays,
//     this.coverage,
//     this.type,
//     this.path,
//   });
//
//   factory DocumentationModel.fromJson(Map<String, dynamic> json) => DocumentationModel(
//     id: json["id"],
//     name: json["name"],
//     status: json["status"],
//     expirationDate: json["expiration_date"],
//     remainingDays: json["remaining_days"],
//     coverage: json["coverage"],
//     type: json["type"],
//     path: json["path"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "name": name,
//     "status": status,
//     "expiration_date": expirationDate,
//     "remaining_days": remainingDays,
//     "coverage": coverage,
//     "type": type,
//     "path": path,
//   };
// }


// To parse this JSON data, do
//
//     final vaultResponseModel = vaultResponseModelFromJson(jsonString);

VaultResponseModel vaultResponseModelFromJson(String str) => VaultResponseModel.fromJson(json.decode(str));

String vaultResponseModelToJson(VaultResponseModel data) => json.encode(data.toJson());

class VaultResponseModel {
  bool? success;
  String? message;
  List<DocumentationModel>? data;
  int? code;

  VaultResponseModel({
    this.success,
    this.message,
    this.data,
    this.code,
  });

  factory VaultResponseModel.fromJson(Map<String, dynamic> json) => VaultResponseModel(
    success: json["success"],
    message: json["message"],
    data: json["data"] == null ? [] : List<DocumentationModel>.from(json["data"]!.map((x) => DocumentationModel.fromJson(x))),
    code: json["code"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "code": code,
  };
}

class DocumentationModel{
  int? id;
  String? name;
  String? status;
  String? expirationDate;
  int? remainingDays;
  dynamic coverage;
  String? type;
  String? path;
  String? product;
  String? activationDate;
  String? provider;
  String? fileUrl;

  DocumentationModel({
    this.id,
    this.name,
    this.status,
    this.expirationDate,
    this.remainingDays,
    this.coverage,
    this.type,
    this.path,
    this.product,
    this.activationDate,
    this.provider,
    this.fileUrl,
  });

  factory DocumentationModel.fromJson(Map<String, dynamic> json) => DocumentationModel(
    id: json["id"],
    name: json["name"],
    status: json["status"],
    expirationDate: json["expiration_date"],
    remainingDays: json["remaining_days"],
    coverage: json["coverage"],
    type: json["type"],
    path: json["path"],
    product: json["product"],
    activationDate: json["activation_date"],
    provider: json["provider"],
    fileUrl: json["file_url"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "status": status,
    "expiration_date": expirationDate,
    "remaining_days": remainingDays,
    "coverage": coverage,
    "type": type,
    "path": path,
    "product": product,
    "activation_date": activationDate,
    "provider": provider,
    "file_url": fileUrl,
  };

  String get coverageLength {
    if (coverage != null) {
      try {
        final monthsVal = int.tryParse(coverage.toString());
        if (monthsVal != null && monthsVal > 0) {
          if (monthsVal % 12 == 0) {
            final years = monthsVal ~/ 12;
            return "$years Year${years > 1 ? 's' : ''}";
          }
          return "$monthsVal Month${monthsVal > 1 ? 's' : ''}";
        }
      } catch (e) {
        // ignore error and fallback to date difference
      }
    }

    if (activationDate == null || expirationDate == null) return "N/A";
    try {
      final start = DateTime.parse(activationDate!);
      final end = DateTime.parse(expirationDate!);
      final difference = end.difference(start).inDays;
      if (difference <= 0) return "N/A";
      
      final years = difference ~/ 365;
      final remainingDays = difference % 365;
      final months = remainingDays ~/ 30;
      
      if (years > 0) {
        if (months > 0) {
          return "$years Year${years > 1 ? 's' : ''} $months Month${months > 1 ? 's' : ''}";
        }
        return "$years Year${years > 1 ? 's' : ''}";
      } else if (months > 0) {
        return "$months Month${months > 1 ? 's' : ''}";
      } else {
        return "$difference Day${difference > 1 ? 's' : ''}";
      }
    } catch (e) {
      return "N/A";
    }
  }
}
