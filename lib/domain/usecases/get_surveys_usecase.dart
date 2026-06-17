import '../../data/models/survey_model.dart';
import '../repositories/survey_repository.dart';

class GetSurveysUseCase {
  final SurveyRepository _repository;
  GetSurveysUseCase(this._repository);

  List<SurveyModel> call() => _repository.getSurveys();
}
