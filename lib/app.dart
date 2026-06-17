import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'core/constants/app_routes.dart';
import 'core/theme/app_theme.dart';
import 'data/models/survey_response_model.dart';
import 'presentation/dashboard/dashboard_screen.dart';
import 'presentation/surveys/survey_list_screen.dart';
import 'presentation/respondent/respondent_info_screen.dart';
import 'presentation/survey_form/survey_form_screen.dart';
import 'presentation/submission/submission_success_screen.dart';
import 'presentation/responses/responses_list_screen.dart';
import 'presentation/responses/response_detail_screen.dart';

final _router = GoRouter(
  initialLocation: AppRoutes.dashboard,
  routes: [
    GoRoute(
      path: AppRoutes.dashboard,
      builder: (context, state) => const DashboardScreen(),
    ),
    GoRoute(
      path: AppRoutes.surveys,
      builder: (context, state) => const SurveyListScreen(),
    ),
    GoRoute(
      path: AppRoutes.respondentInfo,
      builder: (context, state) => const RespondentInfoScreen(),
    ),
    GoRoute(
      path: AppRoutes.surveyForm,
      builder: (context, state) => const SurveyFormScreen(),
    ),
    GoRoute(
      path: AppRoutes.submissionSuccess,
      builder: (context, state) => const SubmissionSuccessScreen(),
    ),
    GoRoute(
      path: AppRoutes.responses,
      builder: (context, state) => const ResponsesListScreen(),
    ),
    GoRoute(
      path: AppRoutes.responseDetail,
      builder: (context, state) {
        final response = state.extra as SurveyResponseModel;
        return ResponseDetailScreen(response: response);
      },
    ),
  ],
);

class App extends ConsumerWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'Survey Collector',
      theme: AppTheme.darkTheme,
      debugShowCheckedModeBanner: false,
      routerConfig: _router,
    );
  }
}
