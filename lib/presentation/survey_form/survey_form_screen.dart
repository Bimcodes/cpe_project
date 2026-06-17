import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:uuid/uuid.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_routes.dart';
import '../../core/constants/app_strings.dart';
import '../../data/models/question_model.dart';
import '../../data/models/answer_model.dart';
import '../../data/models/survey_response_model.dart';
import '../providers/survey_providers.dart';
import '../providers/response_providers.dart';
import '../widgets/app_button.dart';
import '../widgets/progress_indicator_bar.dart';
import 'question_widgets/single_choice_widget.dart';
import 'question_widgets/multiple_choice_widget.dart';
import 'question_widgets/short_text_widget.dart';
import 'question_widgets/long_text_widget.dart';
import 'question_widgets/number_input_widget.dart';
import 'question_widgets/date_input_widget.dart';

class SurveyFormScreen extends ConsumerWidget {
  const SurveyFormScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final survey = ref.watch(selectedSurveyProvider);
    if (survey == null || survey.questions.isEmpty) {
      return const Scaffold(
        body: Center(child: Text('No survey data')),
      );
    }

    final formState = ref.watch(surveyFormProvider);
    final notifier = ref.read(surveyFormProvider.notifier);
    final currentIndex = formState.currentQuestionIndex;
    final currentQuestion = survey.questions[currentIndex];
    final totalQuestions = survey.questions.length;
    final isLastQuestion = currentIndex == totalQuestions - 1;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(survey.title),
        backgroundColor: AppColors.background,
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => _confirmExit(context, notifier),
        ),
      ),
      body: Column(
        children: [
          // Progress bar
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
            child: SurveyProgressBar(
              current: currentIndex + 1,
              total: totalQuestions,
            ),
          ),

          // Question content
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              transitionBuilder: (child, animation) {
                return FadeTransition(
                  opacity: animation,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0.05, 0),
                      end: Offset.zero,
                    ).animate(animation),
                    child: child,
                  ),
                );
              },
              child: _QuestionPage(
                key: ValueKey(currentIndex),
                question: currentQuestion,
                answer: formState.answers[currentQuestion.id],
                onAnswerChanged: (answer) {
                  notifier.setAnswer(currentQuestion.id, answer);
                },
              ),
            ),
          ),

          // Navigation buttons
          _NavigationBar(
            isFirst: currentIndex == 0,
            isLast: isLastQuestion,
            onPrevious: notifier.previousQuestion,
            onNext: () => _handleNext(context, ref, formState, survey, notifier),
            onSubmit: () => _submit(context, ref, survey, formState),
          ),
        ],
      ),
    );
  }

  void _handleNext(
    BuildContext context,
    WidgetRef ref,
    SurveyFormState formState,
    survey,
    SurveyFormNotifier notifier,
  ) {
    final currentIndex = formState.currentQuestionIndex;
    final question = survey.questions[currentIndex];
    final answer = formState.answers[question.id];

    if (question.isRequired && _isAnswerEmpty(answer)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(AppStrings.fieldRequired),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }
    notifier.nextQuestion();
  }

  bool _isAnswerEmpty(dynamic answer) {
    if (answer == null) return true;
    if (answer is String) return answer.trim().isEmpty;
    if (answer is List) return answer.isEmpty;
    return false;
  }

  void _submit(
    BuildContext context,
    WidgetRef ref,
    survey,
    SurveyFormState formState,
  ) {
    // Validate last question
    final lastQuestion = survey.questions[formState.currentQuestionIndex];
    final lastAnswer = formState.answers[lastQuestion.id];
    if (lastQuestion.isRequired && _isAnswerEmpty(lastAnswer)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(AppStrings.fieldRequired),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    // Build answers list
    final answers = survey.questions.map<AnswerModel>((q) {
      final ans = formState.answers[q.id];
      return AnswerModel(
        questionId: q.id,
        questionText: q.text,
        answerJson: jsonEncode(ans ?? ''),
      );
    }).toList();

    // Build response
    final response = SurveyResponseModel(
      id: const Uuid().v4(),
      surveyId: survey.id,
      surveyTitle: survey.title,
      respondent: formState.respondent!,
      answers: answers,
      submittedAt: DateTime.now(),
    );

    ref.read(responsesNotifierProvider.notifier).saveResponse(response).then((_) {
      ref.read(surveyFormProvider.notifier).reset();
      // ignore: use_build_context_synchronously
      context.go(AppRoutes.submissionSuccess);
    });
  }

  void _confirmExit(BuildContext context, SurveyFormNotifier notifier) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Text(
          'Exit Survey?',
          style: GoogleFonts.outfit(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
        content: Text(
          'Your progress will be lost. Are you sure you want to exit?',
          style: GoogleFonts.inter(color: AppColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              notifier.reset();
              Navigator.of(ctx).pop();
              context.go(AppRoutes.dashboard);
            },
            child: const Text('Exit', style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
  }
}

class _QuestionPage extends StatelessWidget {
  final QuestionModel question;
  final dynamic answer;
  final void Function(dynamic) onAnswerChanged;

  const _QuestionPage({
    super.key,
    required this.question,
    required this.answer,
    required this.onAnswerChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Required badge
          if (question.isRequired)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: AppColors.error.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                'Required',
                style: GoogleFonts.inter(
                  fontSize: 11,
                  color: AppColors.error,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          const SizedBox(height: 10),

          // Question text
          Text(
            question.text,
            style: GoogleFonts.outfit(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 24),

          // Answer widget
          _buildAnswerWidget(),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildAnswerWidget() {
    switch (question.type) {
      case QuestionType.singleChoice:
        return SingleChoiceWidget(
          question: question,
          selectedOption: answer as String?,
          onSelected: onAnswerChanged,
        );
      case QuestionType.multipleChoice:
        return MultipleChoiceWidget(
          question: question,
          selectedOptions:
              (answer as List<dynamic>?)?.cast<String>() ?? [],
          onChanged: onAnswerChanged,
        );
      case QuestionType.shortText:
        return ShortTextWidget(
          question: question,
          initialValue: answer as String?,
          onChanged: onAnswerChanged,
        );
      case QuestionType.longText:
        return LongTextWidget(
          question: question,
          initialValue: answer as String?,
          onChanged: onAnswerChanged,
        );
      case QuestionType.number:
        return NumberInputWidget(
          question: question,
          initialValue: answer as String?,
          onChanged: onAnswerChanged,
        );
      case QuestionType.date:
        return DateInputWidget(
          question: question,
          initialValue: answer as String?,
          onChanged: onAnswerChanged,
        );
    }
  }
}

class _NavigationBar extends StatelessWidget {
  final bool isFirst;
  final bool isLast;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback onSubmit;

  const _NavigationBar({
    required this.isFirst,
    required this.isLast,
    required this.onPrevious,
    required this.onNext,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.cardBorder)),
      ),
      child: Row(
        children: [
          if (!isFirst) ...[
            Expanded(
              child: AppButton(
                label: AppStrings.previous,
                onPressed: onPrevious,
                variant: AppButtonVariant.outlined,
              ),
            ),
            const SizedBox(width: 12),
          ],
          Expanded(
            flex: 2,
            child: AppButton(
              label: isLast ? AppStrings.submit : AppStrings.next,
              onPressed: isLast ? onSubmit : onNext,
            ),
          ),
        ],
      ),
    );
  }
}
