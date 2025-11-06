// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'innings.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class InningsAdapter extends TypeAdapter<Innings> {
  @override
  final int typeId = 2;

  @override
  Innings read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Innings(
      id: fields[0] as String,
      teamName: fields[1] as String,
      balls: (fields[2] as List).cast<Ball>(),
      wickets: fields[3] as int,
      totalOvers: fields[4] as int,
      startTime: fields[5] as DateTime,
      endTime: fields[6] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, Innings obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.teamName)
      ..writeByte(2)
      ..write(obj.balls)
      ..writeByte(3)
      ..write(obj.wickets)
      ..writeByte(4)
      ..write(obj.totalOvers)
      ..writeByte(5)
      ..write(obj.startTime)
      ..writeByte(6)
      ..write(obj.endTime);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is InningsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
