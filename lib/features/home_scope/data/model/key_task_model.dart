

class KeyTaskModel {
  int id;
  String taskTitle;
  String type;
  String description;
  DateTime startDate;
  DateTime endDate;
  dynamic cost;

  KeyTaskModel({
    required this.id,
    required this.taskTitle,
    required this.type,
    required this.description,
    required this.startDate,
    required this.endDate,
    required this.cost
  });

}
