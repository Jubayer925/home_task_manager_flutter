
import 'dart:ui';

class GoalsModel {
  final String title;
  final int percent;
  final String remaining;
  final String dueDate;
  final Color progressColor;

  GoalsModel({
    required this.title,
    required this.percent,
    required this.remaining,
    required this.dueDate,
    required this.progressColor,
  });
}