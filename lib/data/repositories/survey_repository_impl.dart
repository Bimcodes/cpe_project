import '../../domain/repositories/survey_repository.dart';
import '../datasources/local/survey_definitions.dart';
import '../models/survey_model.dart';

class SurveyRepositoryImpl implements SurveyRepository {
  @override
  List<SurveyModel> getSurveys() {
    return appSurveys.where((s) => s.isActive).toList();
  }

  @override
  SurveyModel? getSurveyById(String id) {
    try {
      return appSurveys.firstWhere((s) => s.id == id);
    } catch (_) {
      return null;
    }
  }
}
