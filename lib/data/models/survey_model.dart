import 'package:hive_flutter/hive_flutter.dart';
import 'question_model.dart';

part 'survey_model.g.dart';

@HiveType(typeId: 2)
class SurveyModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final int estimatedMinutes;

  @HiveField(4)
  final List<QuestionModel> questions;

  @HiveField(5)
  final bool isActive;

  SurveyModel({
    required this.id,
    required this.title,
    required this.description,
    required this.estimatedMinutes,
    required this.questions,
    this.isActive = true,
  });

  int get questionCount => questions.length;
}
