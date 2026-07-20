


// import 'dart:convert';
//
// FamilyFlowTaskModel familyFlowTaskModelFromJson(String str) => FamilyFlowTaskModel.fromJson(json.decode(str));
//
// String familyFlowTaskModelToJson(FamilyFlowTaskModel data) => json.encode(data.toJson());
//
// class FamilyFlowTaskModel {
//   bool? success;
//   String? message;
//   Map<String, List<Datum>>? data;
//   int? code;
//
//   FamilyFlowTaskModel({
//     this.success,
//     this.message,
//     this.data,
//     this.code,
//   });
//
//   factory FamilyFlowTaskModel.fromJson(Map<String, dynamic> json) => FamilyFlowTaskModel(
//     success: json["success"],
//     message: json["message"],
//     data: Map.from(json["data"]!).map((k, v) => MapEntry<String, List<Datum>>(k, List<Datum>.from(v.map((x) => Datum.fromJson(x))))),
//     code: json["code"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "success": success,
//     "message": message,
//     "data": Map.from(data!).map((k, v) => MapEntry<String, dynamic>(k, List<dynamic>.from(v.map((x) => x.toJson())))),
//     "code": code,
//   };
// }
//
// class Datum {
//   int? id;
//   int? userId;
//   String? type;
//   String? title;
//   DateTime? date;
//   String? startTime;
//   String? endTime;
//   String? category;
//   AssignedBy? assignedBy;
//   String? colorCode;
//   int? hightPriority;
//   String? status;
//   DateTime? createdAt;
//   DateTime? updatedAt;
//
//   Datum({
//     this.id,
//     this.userId,
//     this.type,
//     this.title,
//     this.date,
//     this.startTime,
//     this.endTime,
//     this.category,
//     this.assignedBy,
//     this.colorCode,
//     this.hightPriority,
//     this.status,
//     this.createdAt,
//     this.updatedAt,
//   });
//
//   factory Datum.fromJson(Map<String, dynamic> json) => Datum(
//     id: json["id"],
//     userId: json["user_id"],
//     type: json["type"],
//     title: json["title"],
//     date: json["date"] == null ? null : DateTime.parse(json["date"]),
//     startTime: json["start_time"],
//     endTime: json["end_time"],
//     category: json["category"],
//     assignedBy: json["assigned_by"] == null ? null : AssignedBy.fromJson(json["assigned_by"]),
//     colorCode: json["color_code"],
//     hightPriority: json["hight_priority"],
//     status: json["status"],
//     createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
//     updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "user_id": userId,
//     "type": type,
//     "title": title,
//     "date": "${date!.year.toString().padLeft(4, '0')}-${date!.month.toString().padLeft(2, '0')}-${date!.day.toString().padLeft(2, '0')}",
//     "start_time": startTime,
//     "end_time": endTime,
//     "category": category,
//     "assigned_by": assignedBy?.toJson(),
//     "color_code": colorCode,
//     "hight_priority": hightPriority,
//     "status": status,
//     "created_at": createdAt?.toIso8601String(),
//     "updated_at": updatedAt?.toIso8601String(),
//   };
// }
//
// class AssignedBy {
//   int? id;
//   String? name;
//   String? avatar;
//
//   AssignedBy({
//     this.id,
//     this.name,
//     this.avatar,
//   });
//
//   factory AssignedBy.fromJson(Map<String, dynamic> json) => AssignedBy(
//     id: json["id"],
//     name: json["name"],
//     avatar: json["avatar"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "name": name,
//     "avatar": avatar,
//   };
// }



import 'dart:convert';

FamilyFlowTaskModel familyFlowTaskModelFromJson(String str) =>
    FamilyFlowTaskModel.fromJson(json.decode(str));

String familyFlowTaskModelToJson(FamilyFlowTaskModel data) =>
    json.encode(data.toJson());

class FamilyFlowTaskModel {
  bool? success;
  String? message;
  Map<String, List<Datum>> data;
  int? code;

  FamilyFlowTaskModel({
    this.success,
    this.message,
    required this.data,
    this.code,
  });

  factory FamilyFlowTaskModel.fromJson(Map<String, dynamic> json) {
    final rawData = json['data'];

    Map<String, List<Datum>> parsedData = {};

    if (rawData is Map) {
      rawData.forEach((key, value) {
        if (value is List) {
          parsedData[key] =
              value.map((e) => Datum.fromJson(e)).toList();
        }
      });
    }

    return FamilyFlowTaskModel(
      success: json['success'],
      message: json['message'],
      data: parsedData,
      code: json['code'],
    );
  }

  Map<String, dynamic> toJson() => {
    'success': success,
    'message': message,
    'data': data.map(
          (key, value) =>
          MapEntry(key, value.map((e) => e.toJson()).toList()),
    ),
    'code': code,
  };
}


class Datum {
  int? id;
  int? userId;
  String? type;
  String? title;
  DateTime? date;
  String? startTime;
  String? endTime;
  String? category;
  AssignedBy? assignedBy;
  String? colorCode;
  int? hightPriority;
  String? status;
  DateTime? createdAt;
  DateTime? updatedAt;

  Datum({
    this.id,
    this.userId,
    this.type,
    this.title,
    this.date,
    this.startTime,
    this.endTime,
    this.category,
    this.assignedBy,
    this.colorCode,
    this.hightPriority,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json['id'],
    userId: json['user_id'],
    type: json['type'],
    title: json['title'],
    date:
    json['date'] != null ? DateTime.parse(json['date']) : null,
    startTime: json['start_time'],
    endTime: json['end_time'],
    category: json['category']?.toString(),
    assignedBy: json['assigned_by'] != null
        ? AssignedBy.fromJson(json['assigned_by'])
        : null,
    colorCode: json['color_code'],
    hightPriority: json['hight_priority'],
    status: json['status'],
    createdAt: json['created_at'] != null
        ? DateTime.parse(json['created_at'])
        : null,
    updatedAt: json['updated_at'] != null
        ? DateTime.parse(json['updated_at'])
        : null,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'user_id': userId,
    'type': type,
    'title': title,
    'date': date != null
        ? '${date!.year.toString().padLeft(4, '0')}-'
        '${date!.month.toString().padLeft(2, '0')}-'
        '${date!.day.toString().padLeft(2, '0')}'
        : null,
    'start_time': startTime,
    'end_time': endTime,
    'category': category,
    'assigned_by': assignedBy?.toJson(),
    'color_code': colorCode,
    'hight_priority': hightPriority,
    'status': status,
    'created_at': createdAt?.toIso8601String(),
    'updated_at': updatedAt?.toIso8601String(),
  };
}

class AssignedBy {
  int? id;
  String? name;
  String? avatar;

  AssignedBy({
    this.id,
    this.name,
    this.avatar,
  });

  factory AssignedBy.fromJson(Map<String, dynamic> json) => AssignedBy(
    id: json['id'],
    name: json['name'],
    avatar: json['avatar'],
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'avatar': avatar,
  };
}
