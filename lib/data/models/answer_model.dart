import 'package:hive_flutter/hive_flutter.dart';

part 'answer_model.g.dart';

@HiveType(typeId: 4)
class AnswerModel extends HiveObject {
  @HiveField(0)
  final String questionId;

  @HiveField(1)
  final String questionText;

  @HiveField(2)
  // Stored as a JSON-encoded string to support dynamic types
  final String answerJson;

  AnswerModel({
    required this.questionId,
    required this.questionText,
    required this.answerJson,
  });
}
