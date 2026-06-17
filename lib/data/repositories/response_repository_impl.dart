import '../../domain/repositories/response_repository.dart';
import '../datasources/local/response_local_dao.dart';
import '../models/survey_response_model.dart';

class ResponseRepositoryImpl implements ResponseRepository {
  final ResponseLocalDao _dao;

  ResponseRepositoryImpl(this._dao);

  @override
  Future<void> saveResponse(SurveyResponseModel response) =>
      _dao.saveResponse(response);

  @override
  List<SurveyResponseModel> getAllResponses() => _dao.getAllResponses();

  @override
  List<SurveyResponseModel> getResponsesForSurvey(String surveyId) =>
      _dao.getResponsesForSurvey(surveyId);

  @override
  int getTotalCount() => _dao.getTotalCount();

  @override
  int getTodayCount() => _dao.getTodayCount();

  @override
  SurveyResponseModel? getResponseById(String id) => _dao.getResponseById(id);

  @override
  Future<void> deleteResponse(String id) => _dao.deleteResponse(id);
}
