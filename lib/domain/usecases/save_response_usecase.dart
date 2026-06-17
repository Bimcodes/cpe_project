import '../../data/models/survey_response_model.dart';
import '../repositories/response_repository.dart';

class SaveResponseUseCase {
  final ResponseRepository _repository;
  SaveResponseUseCase(this._repository);

  Future<void> call(SurveyResponseModel response) =>
      _repository.saveResponse(response);
}
