import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_routes.dart';
import '../../core/constants/app_strings.dart';
import '../../core/utils/date_formatter.dart';
import '../../data/models/survey_response_model.dart';
import '../providers/dashboard_providers.dart';
import '../providers/response_providers.dart';
import '../providers/survey_providers.dart';
import '../widgets/stat_card.dart';
import '../widgets/survey_card.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(dashboardStatsProvider);
    final surveys = ref.watch(surveysProvider);
    final responses = ref.watch(responsesNotifierProvider);
    final recentResponses = responses.take(3).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(context),
          SliverPadding(
            padding: const EdgeInsets.all(20),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Stats Row
                Row(
                  children: [
                    Expanded(
                      child: StatCard(
                        label: AppStrings.totalCollected,
                        value: stats.totalCollected.toString(),
                        icon: Icons.check_circle_outline,
                        gradientColors: AppColors.primaryGradient,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: StatCard(
                        label: AppStrings.todaySurveys,
                        value: stats.todayCount.toString(),
                        icon: Icons.today_outlined,
                        gradientColors: AppColors.accentGradient,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: StatCard(
                        label: AppStrings.availableSurveys,
                        value: stats.availableSurveys.toString(),
                        icon: Icons.list_alt_outlined,
                        gradientColors: [AppColors.warning, const Color(0xFFFF6F00)],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 28),

                // Available Surveys Section
                _SectionHeader(
                  title: AppStrings.availableSurveys,
                  actionLabel: surveys.length > 3 ? AppStrings.viewAll : null,
                  onAction: surveys.length > 3
                      ? () => context.push(AppRoutes.surveys)
                      : null,
                ),
                const SizedBox(height: 12),
                if (surveys.isEmpty)
                  _EmptyState(
                    icon: Icons.list_alt_outlined,
                    message: AppStrings.noSurveys,
                  )
                else
                  ...surveys.take(3).map((survey) => SurveyCard(
                        survey: survey,
                        onTap: () {
                          ref.read(selectedSurveyProvider.notifier).state =
                              survey;
                          context.push(AppRoutes.respondentInfo);
                        },
                      )),
                const SizedBox(height: 28),

                // Recent Responses Section
                _SectionHeader(
                  title: AppStrings.recentResponses,
                  actionLabel: responses.length > 3 ? AppStrings.viewAll : null,
                  onAction: responses.length > 3
                      ? () => context.push(AppRoutes.responses)
                      : null,
                ),
                const SizedBox(height: 12),
                if (recentResponses.isEmpty)
                  _EmptyState(
                    icon: Icons.inbox_outlined,
                    message: AppStrings.noResponses,
                  )
                else
                  ...recentResponses
                      .map((r) => _ResponseTile(response: r)),

                const SizedBox(height: 40),
              ]),
            ),
          ),
        ],
      ),
      floatingActionButton: surveys.isNotEmpty
          ? FloatingActionButton.extended(
              onPressed: () => context.push(AppRoutes.surveys),
              backgroundColor: AppColors.primary,
              icon: const Icon(Icons.add, color: Colors.white),
              label: Text(
                'New Survey',
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            )
          : null,
    );
  }

  Widget _buildSliverAppBar(BuildContext context) {
    final now = DateTime.now();
    final greeting = _getGreeting(now.hour);

    return SliverAppBar(
      expandedHeight: 140,
      floating: false,
      pinned: true,
      backgroundColor: AppColors.background,
      surfaceTintColor: Colors.transparent,
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColors.background, AppColors.surface],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          padding: const EdgeInsets.fromLTRB(20, 60, 20, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                greeting,
                style: GoogleFonts.inter(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                AppStrings.appName,
                style: GoogleFonts.outfit(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.history_outlined, color: AppColors.textSecondary),
          onPressed: () => context.push(AppRoutes.responses),
          tooltip: 'Saved Responses',
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  String _getGreeting(int hour) {
    if (hour < 12) return 'Good Morning 🌅';
    if (hour < 17) return 'Good Afternoon ☀️';
    return 'Good Evening 🌙';
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  const _SectionHeader({
    required this.title,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: GoogleFonts.outfit(
            fontSize: 17,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        if (actionLabel != null)
          GestureDetector(
            onTap: onAction,
            child: Text(
              actionLabel!,
              style: GoogleFonts.inter(
                fontSize: 13,
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
      ],
    );
  }
}

class _EmptyState extends StatelessWidget {
  final IconData icon;
  final String message;

  const _EmptyState({required this.icon, required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        children: [
          Icon(icon, size: 40, color: AppColors.textMuted),
          const SizedBox(height: 8),
          Text(
            message,
            style: const TextStyle(color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }
}

class _ResponseTile extends StatelessWidget {
  final SurveyResponseModel response;

  const _ResponseTile({required this.response});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.accent.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.person_outline,
              color: AppColors.accent,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  response.respondent.name,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  response.surveyTitle,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Text(
            DateFormatter.formatDateTime(response.submittedAt),
            style: GoogleFonts.inter(
              fontSize: 11,
              color: AppColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}
