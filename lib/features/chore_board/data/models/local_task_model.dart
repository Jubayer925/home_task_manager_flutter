


class LocalTaskModel {
  final int id;
  final int roomId;
  final String taskName;
  final String frequency;
  // final String date;
  final String lastCleaned;
  final String assignedTo;
  final double score;

  LocalTaskModel({
    required this.id,
    required this.roomId,
    required this.taskName,
    required this.frequency,
    // required this.date,
    required this.lastCleaned,
    required this.assignedTo,
    required this.score,
  });
}
