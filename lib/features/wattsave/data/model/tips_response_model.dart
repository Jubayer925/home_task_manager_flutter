//
//
// import 'dart:convert';
//
// TipsResponseModel tipsResponseModelFromJson(String str) => TipsResponseModel.fromJson(json.decode(str));
//
// String tipsResponseModelToJson(TipsResponseModel data) => json.encode(data.toJson());
//
// class TipsResponseModel {
//   bool? success;
//   String? message;
//   List<Datum>? data;
//   int? code;
//
//   TipsResponseModel({
//     this.success,
//     this.message,
//     this.data,
//     this.code,
//   });
//
//   factory TipsResponseModel.fromJson(Map<String, dynamic> json) => TipsResponseModel(
//     success: json["success"],
//     message: json["message"],
//     data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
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
// class Datum {
//   int? id;
//   String? title;
//   String? shortDescription;
//   String? status;
//   int? sort;
//   DateTime? createdAt;
//   DateTime? updatedAt;
//
//   Datum({
//     this.id,
//     this.title,
//     this.shortDescription,
//     this.status,
//     this.sort,
//     this.createdAt,
//     this.updatedAt,
//   });
//
//   factory Datum.fromJson(Map<String, dynamic> json) => Datum(
//     id: json["id"],
//     title: json["title"],
//     shortDescription: json["short_description"],
//     status: json["status"],
//     sort: json["sort"],
//     createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
//     updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "title": title,
//     "short_description": shortDescription,
//     "status": status,
//     "sort": sort,
//     "created_at": createdAt?.toIso8601String(),
//     "updated_at": updatedAt?.toIso8601String(),
//   };
// }


// To parse this JSON data, do
//
//     final tipsResponseModel = tipsResponseModelFromJson(jsonString);

import 'dart:convert';

TipsResponseModel tipsResponseModelFromJson(String str) => TipsResponseModel.fromJson(json.decode(str));

String tipsResponseModelToJson(TipsResponseModel data) => json.encode(data.toJson());

class TipsResponseModel {
  bool? success;
  String? message;
  Data? data;
  int? code;

  TipsResponseModel({
    this.success,
    this.message,
    this.data,
    this.code,
  });

  factory TipsResponseModel.fromJson(Map<String, dynamic> json) => TipsResponseModel(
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
  int? currentPage;
  List<Datum>? data;
  String? firstPageUrl;
  int? from;
  int? lastPage;
  String? lastPageUrl;
  List<Link>? links;
  dynamic nextPageUrl;
  String? path;
  int? perPage;
  dynamic prevPageUrl;
  int? to;
  int? total;

  Data({
    this.currentPage,
    this.data,
    this.firstPageUrl,
    this.from,
    this.lastPage,
    this.lastPageUrl,
    this.links,
    this.nextPageUrl,
    this.path,
    this.perPage,
    this.prevPageUrl,
    this.to,
    this.total,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    currentPage: json["current_page"],
    data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
    firstPageUrl: json["first_page_url"],
    from: json["from"],
    lastPage: json["last_page"],
    lastPageUrl: json["last_page_url"],
    links: json["links"] == null ? [] : List<Link>.from(json["links"]!.map((x) => Link.fromJson(x))),
    nextPageUrl: json["next_page_url"],
    path: json["path"],
    perPage: json["per_page"],
    prevPageUrl: json["prev_page_url"],
    to: json["to"],
    total: json["total"],
  );

  Map<String, dynamic> toJson() => {
    "current_page": currentPage,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "first_page_url": firstPageUrl,
    "from": from,
    "last_page": lastPage,
    "last_page_url": lastPageUrl,
    "links": links == null ? [] : List<dynamic>.from(links!.map((x) => x.toJson())),
    "next_page_url": nextPageUrl,
    "path": path,
    "per_page": perPage,
    "prev_page_url": prevPageUrl,
    "to": to,
    "total": total,
  };
}

class Datum {
  int? id;
  String? title;
  String? shortDescription;
  String? status;
  int? sort;
  DateTime? createdAt;
  DateTime? updatedAt;

  Datum({
    this.id,
    this.title,
    this.shortDescription,
    this.status,
    this.sort,
    this.createdAt,
    this.updatedAt,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    title: json["title"],
    shortDescription: json["short_description"],
    status: json["status"],
    sort: json["sort"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "short_description": shortDescription,
    "status": status,
    "sort": sort,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}

class Link {
  String? url;
  String? label;
  int? page;
  bool? active;

  Link({
    this.url,
    this.label,
    this.page,
    this.active,
  });

  factory Link.fromJson(Map<String, dynamic> json) => Link(
    url: json["url"],
    label: json["label"],
    page: json["page"],
    active: json["active"],
  );

  Map<String, dynamic> toJson() => {
    "url": url,
    "label": label,
    "page": page,
    "active": active,
  };
}
