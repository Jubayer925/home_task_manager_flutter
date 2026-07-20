

import 'dart:convert';

ChoresResponseModel choresResponseModelFromJson(String str) => ChoresResponseModel.fromJson(json.decode(str));

String choresResponseModelToJson(ChoresResponseModel data) => json.encode(data.toJson());

class ChoresResponseModel {
  User? user;
  Overview? overview;
  List<ChoreModel>? chores;

  ChoresResponseModel({
    this.user,
    this.overview,
    this.chores,
  });

  factory ChoresResponseModel.fromJson(Map<String, dynamic> json) => ChoresResponseModel(
    user: json["user"] == null ? null : User.fromJson(json["user"]),
    overview: json["overview"] == null ? null : Overview.fromJson(json["overview"]),
    chores: json["chores"] == null ? [] : List<ChoreModel>.from(json["chores"]!.map((x) => ChoreModel.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "user": user?.toJson(),
    "overview": overview?.toJson(),
    "chores": chores == null ? [] : List<dynamic>.from(chores!.map((x) => x.toJson())),
  };
}


class ChoreModel {
  int? id;
  String? roomName;
  int? totalTasks;
  dynamic roomCleanliness;
  int? progressPercentage;
  String? type;
  int? iconId;
  String? icon;

  ChoreModel({
    this.id,
    this.roomName,
    this.totalTasks,
    this.roomCleanliness,
    this.progressPercentage,
    this.type,
    this.iconId,
    this.icon,
  });

  factory ChoreModel.fromJson(Map<String, dynamic> json) => ChoreModel(
    id: json["id"],
    roomName: json["room_name"],
    totalTasks: json["total_tasks"],
    roomCleanliness: json["room_cleanliness"],
    progressPercentage: json["progress_percentage"],
    type: json["type"],
    iconId: json["icon_id"],
    icon: json["icon"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "room_name": roomName,
    "total_tasks": totalTasks,
    "room_cleanliness": roomCleanliness,
    "progress_percentage": progressPercentage,
    "type": type,
    "icon_id": iconId,
    "icon": icon,
  };
}

// class ChoreModel {
//   int? id;
//   String? roomName;
//   int? totalTasks;
//   dynamic roomCleanliness;
//   String? type;
//   int? iconId;
//   String? icon;
//
//   ChoreModel({
//     this.id,
//     this.roomName,
//     this.totalTasks,
//     this.roomCleanliness,
//     this.type,
//     this.iconId,
//     this.icon,
//   });
//
//   factory ChoreModel.fromJson(Map<String, dynamic> json) => ChoreModel(
//     id: json["id"],
//     roomName: json["room_name"],
//     totalTasks: json["total_tasks"],
//     roomCleanliness: json["room_cleanliness"],
//     type: json["type"],
//     iconId: json["icon_id"],
//     icon: json["icon"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "room_name": roomName,
//     "total_tasks": totalTasks,
//     "room_cleanliness": roomCleanliness,
//     "type": type,
//     "icon_id": iconId,
//     "icon": icon,
//   };
// }

class Overview {
  dynamic houseCleanlinessScore;
  String? label;
  LeastCleanRoom? leastCleanRoom;

  Overview({
    this.houseCleanlinessScore,
    this.label,
    this.leastCleanRoom,
  });

  factory Overview.fromJson(Map<String, dynamic> json) => Overview(
    houseCleanlinessScore: json["house_cleanliness_score"],
    label: json["label"],
    leastCleanRoom: json["least_clean_room"] == null ? null : LeastCleanRoom.fromJson(json["least_clean_room"]),
  );

  Map<String, dynamic> toJson() => {
    "house_cleanliness_score": houseCleanlinessScore,
    "label": label,
    "least_clean_room": leastCleanRoom?.toJson(),
  };
}

class LeastCleanRoom {
  String? roomName;
  dynamic roomCleanliness;

  LeastCleanRoom({
    this.roomName,
    this.roomCleanliness,
  });

  factory LeastCleanRoom.fromJson(Map<String, dynamic> json) => LeastCleanRoom(
    roomName: json["room_name"],
    roomCleanliness: json["room_cleanliness"],
  );

  Map<String, dynamic> toJson() => {
    "room_name": roomName,
    "room_cleanliness": roomCleanliness,
  };
}

class User {
  int? id;
  String? name;
  String? email;
  dynamic homeName;

  User({
    this.id,
    this.name,
    this.email,
    this.homeName,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json["id"],
    name: json["name"],
    email: json["email"],
    homeName: json["home_name"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "email": email,
    "home_name": homeName,
  };
}





