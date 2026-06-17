import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/usecases/get_dashboard_stats_usecase.dart';
import 'repository_providers.dart';

final dashboardStatsProvider = Provider<DashboardStats>((ref) {
  return ref.watch(getDashboardStatsUseCaseProvider).call();
});
