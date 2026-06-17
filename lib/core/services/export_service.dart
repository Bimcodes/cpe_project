import 'dart:convert';
import 'dart:io';
import 'package:csv/csv.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import '../../data/models/survey_response_model.dart';
import '../../data/datasources/local/survey_definitions.dart';
import '../../data/models/survey_model.dart';
import '../utils/date_formatter.dart';

class ExportService {
  ExportService._();

  /// Converts responses to CSV and opens the system share sheet.
  /// If there are multiple surveys represented in the responses,
  /// they will be grouped and exported as separate CSV files.
  static Future<void> exportToCsv(List<SurveyResponseModel> responses) async {
    if (responses.isEmpty) return;

    // Group responses by survey ID
    final groupedResponses = <String, List<SurveyResponseModel>>{};
    for (final response in responses) {
      groupedResponses.putIfAbsent(response.surveyId, () => []).add(response);
    }

    final tempDir = await getTemporaryDirectory();
    final List<XFile> filesToShare = [];

    for (final entry in groupedResponses.entries) {
      final surveyId = entry.key;
      final surveyResponses = entry.value;

      // Find the survey definition to get ordered questions
      SurveyModel? surveyDef;
      try {
        surveyDef = appSurveys.firstWhere((s) => s.id == surveyId);
      } catch (_) {
        surveyDef = null;
      }

      // Prepare headers
      final List<String> headers = [
        'Respondent ID',
        'Respondent Name',
        'Respondent Gender',
        'Respondent Age',
        'Respondent Occupation',
        'Respondent Location',
        'Submitted At',
      ];

      final List<String> questionIds = [];
      
      if (surveyDef != null) {
        for (final question in surveyDef.questions) {
          // Clean the question text for a cleaner header
          final cleanQuestion = question.text.replaceAll('\n', ' ').replaceAll('\r', ' ');
          headers.add(cleanQuestion);
          questionIds.add(question.id);
        }
      } else {
        // Fallback: collect all unique questions present in the responses
        final Set<String> uniqueQuestionIds = {};
        final Map<String, String> questionTextMap = {};
        
        for (final response in surveyResponses) {
          for (final answer in response.answers) {
            if (uniqueQuestionIds.add(answer.questionId)) {
              questionTextMap[answer.questionId] = answer.questionText.replaceAll('\n', ' ').replaceAll('\r', ' ');
            }
          }
        }
        
        for (final id in uniqueQuestionIds) {
          headers.add(questionTextMap[id] ?? id);
          questionIds.add(id);
        }
      }

      // Build rows
      final List<List<dynamic>> rows = [headers];

      for (final response in surveyResponses) {
        final List<dynamic> row = [
          response.respondent.id,
          response.respondent.name,
          response.respondent.gender,
          response.respondent.age,
          response.respondent.occupation,
          response.respondent.location,
          DateFormatter.formatDateTime(response.submittedAt),
        ];

        // Map answers to columns
        for (final qId in questionIds) {
          String answerText = '';
          try {
            final answer = response.answers.firstWhere((a) => a.questionId == qId);
            answerText = _decodeAnswer(answer.answerJson);
          } catch (_) {
            // Answer not found (skipped conditional question)
            answerText = '';
          }
          row.add(answerText);
        }

        rows.add(row);
      }

      // Convert to CSV string
      final csvString = const ListToCsvConverter().convert(rows);

      // Create file name
      final surveyTitle = surveyDef?.title ?? surveyResponses.first.surveyTitle;
      final cleanTitle = surveyTitle
          .replaceAll(RegExp(r'[^\w\s\-]'), '')
          .replaceAll(RegExp(r'\s+'), '_')
          .toLowerCase();
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final fileName = 'survey_${cleanTitle}_$timestamp.csv';
      
      final file = File('${tempDir.path}/$fileName');
      await file.writeAsString(csvString, encoding: utf8);
      filesToShare.add(XFile(file.path));
    }

    if (filesToShare.isNotEmpty) {
      if (filesToShare.length == 1) {
        await Share.shareXFiles(
          [filesToShare.first],
          subject: 'Survey Responses Export',
        );
      } else {
        await Share.shareXFiles(
          filesToShare,
          subject: 'Survey Responses Export (Multiple Surveys)',
        );
      }
    }
  }

  static String _decodeAnswer(String answerJson) {
    try {
      final decoded = jsonDecode(answerJson);
      if (decoded is List) return decoded.join(', ');
      if (decoded == null || decoded.toString().isEmpty) return '';
      return decoded.toString();
    } catch (_) {
      return answerJson;
    }
  }
}
