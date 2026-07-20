
import 'dart:ui';

class UpcomingTaskModel {
  final String dayName;
  final int date;
  final String title;
  final Color bgColor;
  final Color borderColor;
  final Color textColor;

  UpcomingTaskModel({
    required this.dayName,
    required this.date,
    required this.title,
    required this.bgColor,
    required this.borderColor,
    required this.textColor,
  });
}