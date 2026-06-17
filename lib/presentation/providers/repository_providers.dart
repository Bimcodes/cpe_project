import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/local/response_local_dao.dart';
import '../../data/repositories/survey_repository_impl.dart';
import '../../data/repositories/response_repository_impl.dart';
import '../../domain/repositories/survey_repository.dart';
import '../../domain/repositories/response_repository.dart';
import '../../domain/usecases/get_surveys_usecase.dart';
import '../../domain/usecases/save_response_usecase.dart';
import '../../domain/usecases/get_dashboard_stats_usecase.dart';
import '../../domain/usecases/get_responses_usecase.dart';

// DAOs
final responseLocalDaoProvider = Provider<ResponseLocalDao>(
  (ref) => ResponseLocalDao(),
);

// Repositories
final surveyRepositoryProvider = Provider<SurveyRepository>(
  (ref) => SurveyRepositoryImpl(),
);

final responseRepositoryProvider = Provider<ResponseRepository>((ref) {
  final dao = ref.watch(responseLocalDaoProvider);
  return ResponseRepositoryImpl(dao);
});

// Use Cases
final getSurveysUseCaseProvider = Provider<GetSurveysUseCase>((ref) {
  return GetSurveysUseCase(ref.watch(surveyRepositoryProvider));
});

final saveResponseUseCaseProvider = Provider<SaveResponseUseCase>((ref) {
  return SaveResponseUseCase(ref.watch(responseRepositoryProvider));
});

final getDashboardStatsUseCaseProvider =
    Provider<GetDashboardStatsUseCase>((ref) {
  final responseRepo = ref.watch(responseRepositoryProvider);
  final surveyRepo = ref.watch(surveyRepositoryProvider);
  return GetDashboardStatsUseCase(
    responseRepo,
    () => surveyRepo.getSurveys().length,
  );
});

final getResponsesUseCaseProvider = Provider<GetResponsesUseCase>((ref) {
  return GetResponsesUseCase(ref.watch(responseRepositoryProvider));
});
