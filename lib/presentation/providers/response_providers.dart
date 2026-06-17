import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/survey_response_model.dart';
import '../../data/models/respondent_model.dart';
import 'repository_providers.dart';

final allResponsesProvider = Provider<List<SurveyResponseModel>>((ref) {
  return ref.watch(getResponsesUseCaseProvider).call();
});

// Notifier that triggers UI refresh after save
class ResponsesNotifier extends Notifier<List<SurveyResponseModel>> {
  @override
  List<SurveyResponseModel> build() {
    return ref.watch(getResponsesUseCaseProvider).call();
  }

  Future<void> saveResponse(SurveyResponseModel response) async {
    await ref.read(saveResponseUseCaseProvider).call(response);
    state = ref.read(getResponsesUseCaseProvider).call();
  }

  void refresh() {
    state = ref.read(getResponsesUseCaseProvider).call();
  }
}

final responsesNotifierProvider =
    NotifierProvider<ResponsesNotifier, List<SurveyResponseModel>>(
  ResponsesNotifier.new,
);

// Survey form state
class SurveyFormState {
  final RespondentModel? respondent;
  final Map<String, dynamic> answers;
  final int currentQuestionIndex;

  const SurveyFormState({
    this.respondent,
    this.answers = const {},
    this.currentQuestionIndex = 0,
  });

  SurveyFormState copyWith({
    RespondentModel? respondent,
    Map<String, dynamic>? answers,
    int? currentQuestionIndex,
  }) {
    return SurveyFormState(
      respondent: respondent ?? this.respondent,
      answers: answers ?? this.answers,
      currentQuestionIndex:
          currentQuestionIndex ?? this.currentQuestionIndex,
    );
  }
}

class SurveyFormNotifier extends Notifier<SurveyFormState> {
  @override
  SurveyFormState build() => const SurveyFormState();

  void setRespondent(RespondentModel respondent) {
    state = state.copyWith(respondent: respondent);
  }

  void setAnswer(String questionId, dynamic answer) {
    final newAnswers = Map<String, dynamic>.from(state.answers);
    newAnswers[questionId] = answer;
    state = state.copyWith(answers: newAnswers);
  }

  void nextQuestion() {
    state = state.copyWith(
        currentQuestionIndex: state.currentQuestionIndex + 1);
  }

  void previousQuestion() {
    if (state.currentQuestionIndex > 0) {
      state = state.copyWith(
          currentQuestionIndex: state.currentQuestionIndex - 1);
    }
  }

  void goToQuestion(int index) {
    state = state.copyWith(currentQuestionIndex: index);
  }

  void reset() {
    state = const SurveyFormState();
  }
}

final surveyFormProvider =
    NotifierProvider<SurveyFormNotifier, SurveyFormState>(
  SurveyFormNotifier.new,
);
