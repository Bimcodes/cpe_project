// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'respondent_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class RespondentModelAdapter extends TypeAdapter<RespondentModel> {
  @override
  final int typeId = 3;

  @override
  RespondentModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return RespondentModel(
      id: fields[0] as String,
      name: fields[1] as String,
      gender: fields[2] as String,
      age: fields[3] as int,
      occupation: fields[4] as String,
      location: fields[5] as String,
    );
  }

  @override
  void write(BinaryWriter writer, RespondentModel obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.gender)
      ..writeByte(3)
      ..write(obj.age)
      ..writeByte(4)
      ..write(obj.occupation)
      ..writeByte(5)
      ..write(obj.location);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RespondentModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
