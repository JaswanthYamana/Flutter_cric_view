// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'match.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class MatchAdapter extends TypeAdapter<Match> {
  @override
  final int typeId = 3;

  @override
  Match read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Match(
      id: fields[0] as String,
      matchTitle: fields[1] as String,
      teamA: fields[2] as String,
      teamB: fields[3] as String,
      innings1: fields[4] as Innings?,
      innings2: fields[5] as Innings?,
      startTime: fields[6] as DateTime,
      endTime: fields[7] as DateTime?,
      winner: fields[8] as String?,
      oversPerInnings: fields[9] as int,
      isCompleted: fields[10] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, Match obj) {
    writer
      ..writeByte(11)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.matchTitle)
      ..writeByte(2)
      ..write(obj.teamA)
      ..writeByte(3)
      ..write(obj.teamB)
      ..writeByte(4)
      ..write(obj.innings1)
      ..writeByte(5)
      ..write(obj.innings2)
      ..writeByte(6)
      ..write(obj.startTime)
      ..writeByte(7)
      ..write(obj.endTime)
      ..writeByte(8)
      ..write(obj.winner)
      ..writeByte(9)
      ..write(obj.oversPerInnings)
      ..writeByte(10)
      ..write(obj.isCompleted);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MatchAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
