import 'package:hive_flutter/hive_flutter.dart';

part 'respondent_model.g.dart';

@HiveType(typeId: 3)
class RespondentModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String gender;

  @HiveField(3)
  final int age;

  @HiveField(4)
  final String occupation;

  @HiveField(5)
  final String location;

  RespondentModel({
    required this.id,
    required this.name,
    required this.gender,
    required this.age,
    required this.occupation,
    required this.location,
  });
}
