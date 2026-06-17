import 'package:hive_flutter/hive_flutter.dart';
import 'respondent_model.dart';
import 'answer_model.dart';

part 'survey_response_model.g.dart';

@HiveType(typeId: 5)
class SurveyResponseModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String surveyId;

  @HiveField(2)
  final String surveyTitle;

  @HiveField(3)
  final RespondentModel respondent;

  @HiveField(4)
  final List<AnswerModel> answers;

  @HiveField(5)
  final DateTime submittedAt;

  SurveyResponseModel({
    required this.id,
    required this.surveyId,
    required this.surveyTitle,
    required this.respondent,
    required this.answers,
    required this.submittedAt,
  });
}
