import 'package:hive_flutter/hive_flutter.dart';

part 'question_model.g.dart';

@HiveType(typeId: 0)
enum QuestionType {
  @HiveField(0)
  singleChoice,

  @HiveField(1)
  multipleChoice,

  @HiveField(2)
  shortText,

  @HiveField(3)
  longText,

  @HiveField(4)
  number,

  @HiveField(5)
  date,
}

@HiveType(typeId: 1)
class QuestionModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final QuestionType type;

  @HiveField(2)
  final String text;

  @HiveField(3)
  final List<String> options;

  @HiveField(4)
  final bool isRequired;

  @HiveField(5)
  final String? hint;

  QuestionModel({
    required this.id,
    required this.type,
    required this.text,
    this.options = const [],
    this.isRequired = true,
    this.hint,
  });
}
