import 'package:hive_flutter/hive_flutter.dart';
import '../../models/survey_response_model.dart';
import 'hive_service.dart';

class ResponseLocalDao {
  Box<SurveyResponseModel> get _box => HiveService.responsesBoxInstance;

  Future<void> saveResponse(SurveyResponseModel response) async {
    await _box.put(response.id, response);
  }

  List<SurveyResponseModel> getAllResponses() {
    return _box.values.toList()
      ..sort((a, b) => b.submittedAt.compareTo(a.submittedAt));
  }

  List<SurveyResponseModel> getResponsesForSurvey(String surveyId) {
    return _box.values
        .where((r) => r.surveyId == surveyId)
        .toList()
      ..sort((a, b) => b.submittedAt.compareTo(a.submittedAt));
  }

  int getTotalCount() => _box.length;

  int getTodayCount() {
    final now = DateTime.now();
    return _box.values
        .where((r) =>
            r.submittedAt.year == now.year &&
            r.submittedAt.month == now.month &&
            r.submittedAt.day == now.day)
        .length;
  }

  Future<void> deleteResponse(String id) async {
    await _box.delete(id);
  }

  SurveyResponseModel? getResponseById(String id) => _box.get(id);
}
