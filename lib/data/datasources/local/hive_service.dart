import 'package:hive_flutter/hive_flutter.dart';
import '../../models/question_model.dart';
import '../../models/survey_model.dart';
import '../../models/respondent_model.dart';
import '../../models/answer_model.dart';
import '../../models/survey_response_model.dart';

class HiveService {
  static const String responsesBox = 'survey_responses';

  static Future<void> init() async {
    await Hive.initFlutter();

    // Register all adapters
    Hive.registerAdapter(QuestionTypeAdapter());
    Hive.registerAdapter(QuestionModelAdapter());
    Hive.registerAdapter(SurveyModelAdapter());
    Hive.registerAdapter(RespondentModelAdapter());
    Hive.registerAdapter(AnswerModelAdapter());
    Hive.registerAdapter(SurveyResponseModelAdapter());

    // Open boxes
    await Hive.openBox<SurveyResponseModel>(responsesBox);
  }

  static Box<SurveyResponseModel> get responsesBoxInstance =>
      Hive.box<SurveyResponseModel>(responsesBox);
}
