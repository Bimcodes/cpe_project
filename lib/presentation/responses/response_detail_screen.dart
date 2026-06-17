import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/utils/date_formatter.dart';
import '../../data/models/survey_response_model.dart';

class ResponseDetailScreen extends StatelessWidget {
  final SurveyResponseModel response;

  const ResponseDetailScreen({super.key, required this.response});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(AppStrings.responseDetail),
        backgroundColor: AppColors.background,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Respondent card
          _SectionCard(
            title: AppStrings.respondent,
            icon: Icons.person_outline,
            children: [
              _InfoRow(label: 'Name', value: response.respondent.name),
              _InfoRow(label: 'Respondent ID', value: response.respondent.id),
              _InfoRow(label: 'Gender', value: response.respondent.gender),
              _InfoRow(label: 'Age', value: response.respondent.age.toString()),
              _InfoRow(label: 'Occupation', value: response.respondent.occupation),
              _InfoRow(label: 'Location', value: response.respondent.location),
            ],
          ),
          const SizedBox(height: 16),

          // Survey info card
          _SectionCard(
            title: AppStrings.surveyTitle,
            icon: Icons.assignment_outlined,
            children: [
              _InfoRow(label: 'Survey', value: response.surveyTitle),
              _InfoRow(
                label: AppStrings.submittedOn,
                value: DateFormatter.formatDateTime(response.submittedAt),
              ),
              _InfoRow(
                label: 'Total Answers',
                value: '${response.answers.length}',
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Answers
          _SectionCard(
            title: AppStrings.answers,
            icon: Icons.question_answer_outlined,
            children: response.answers.asMap().entries.map((entry) {
              final index = entry.key;
              final answer = entry.value;
              final decoded = _decodeAnswer(answer.answerJson);
              return _AnswerRow(
                index: index + 1,
                question: answer.questionText,
                answer: decoded,
              );
            }).toList(),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  String _decodeAnswer(String answerJson) {
    try {
      final decoded = jsonDecode(answerJson);
      if (decoded is List) return decoded.join(', ');
      if (decoded == null || decoded.toString().isEmpty) return '—';
      return decoded.toString();
    } catch (_) {
      return answerJson;
    }
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<Widget> children;

  const _SectionCard({
    required this.title,
    required this.icon,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
            child: Row(
              children: [
                Icon(icon, size: 18, color: AppColors.primary),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: GoogleFonts.outfit(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: AppColors.cardBorder),
          ...children,
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 13,
                color: AppColors.textMuted,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value.isEmpty ? '—' : value,
              style: GoogleFonts.inter(
                fontSize: 13,
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AnswerRow extends StatelessWidget {
  final int index;
  final String question;
  final String answer;

  const _AnswerRow({
    required this.index,
    required this.question,
    required this.answer,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.cardBorder, width: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  'Q$index',
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    color: AppColors.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  question,
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.only(left: 4),
            child: Text(
              answer,
              style: GoogleFonts.inter(
                fontSize: 14,
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
