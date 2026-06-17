import '../../data/models/survey_response_model.dart';

abstract class ResponseRepository {
  Future<void> saveResponse(SurveyResponseModel response);
  List<SurveyResponseModel> getAllResponses();
  List<SurveyResponseModel> getResponsesForSurvey(String surveyId);
  int getTotalCount();
  int getTodayCount();
  SurveyResponseModel? getResponseById(String id);
  Future<void> deleteResponse(String id);
}
