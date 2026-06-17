// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'survey_response_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SurveyResponseModelAdapter extends TypeAdapter<SurveyResponseModel> {
  @override
  final int typeId = 5;

  @override
  SurveyResponseModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SurveyResponseModel(
      id: fields[0] as String,
      surveyId: fields[1] as String,
      surveyTitle: fields[2] as String,
      respondent: fields[3] as RespondentModel,
      answers: (fields[4] as List).cast<AnswerModel>(),
      submittedAt: fields[5] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, SurveyResponseModel obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.surveyId)
      ..writeByte(2)
      ..write(obj.surveyTitle)
      ..writeByte(3)
      ..write(obj.respondent)
      ..writeByte(4)
      ..write(obj.answers)
      ..writeByte(5)
      ..write(obj.submittedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SurveyResponseModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
