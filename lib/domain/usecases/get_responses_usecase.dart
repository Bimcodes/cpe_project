import '../../data/models/survey_response_model.dart';
import '../repositories/response_repository.dart';

class GetResponsesUseCase {
  final ResponseRepository _repository;
  GetResponsesUseCase(this._repository);

  List<SurveyResponseModel> call() => _repository.getAllResponses();
}
