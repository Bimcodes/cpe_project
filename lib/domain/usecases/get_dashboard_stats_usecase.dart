import '../repositories/response_repository.dart';

class DashboardStats {
  final int totalCollected;
  final int todayCount;
  final int availableSurveys;

  const DashboardStats({
    required this.totalCollected,
    required this.todayCount,
    required this.availableSurveys,
  });
}

class GetDashboardStatsUseCase {
  final ResponseRepository _responseRepo;
  final int Function() _getSurveyCount;

  GetDashboardStatsUseCase(this._responseRepo, this._getSurveyCount);

  DashboardStats call() {
    return DashboardStats(
      totalCollected: _responseRepo.getTotalCount(),
      todayCount: _responseRepo.getTodayCount(),
      availableSurveys: _getSurveyCount(),
    );
  }
}
