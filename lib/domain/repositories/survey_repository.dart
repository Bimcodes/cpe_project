import '../../data/models/survey_model.dart';

abstract class SurveyRepository {
  List<SurveyModel> getSurveys();
  SurveyModel? getSurveyById(String id);
}
