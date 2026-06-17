import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/survey_model.dart';
import 'repository_providers.dart';

final surveysProvider = Provider<List<SurveyModel>>((ref) {
  return ref.watch(getSurveysUseCaseProvider).call();
});

final selectedSurveyProvider = StateProvider<SurveyModel?>((ref) => null);
