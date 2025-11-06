// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ball.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class BallAdapter extends TypeAdapter<Ball> {
  @override
  final int typeId = 0;

  @override
  Ball read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Ball(
      id: fields[0] as String,
      runs: fields[1] as int,
      isWicket: fields[2] as bool,
      isWide: fields[3] as bool,
      isNoBall: fields[4] as bool,
      isBye: fields[5] as bool,
      isLegBye: fields[6] as bool,
      batsmanName: fields[7] as String?,
      bowlerName: fields[8] as String?,
      wicketType: fields[9] as String?,
      timestamp: fields[10] as DateTime,
      commentary: fields[11] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, Ball obj) {
    writer
      ..writeByte(12)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.runs)
      ..writeByte(2)
      ..write(obj.isWicket)
      ..writeByte(3)
      ..write(obj.isWide)
      ..writeByte(4)
      ..write(obj.isNoBall)
      ..writeByte(5)
      ..write(obj.isBye)
      ..writeByte(6)
      ..write(obj.isLegBye)
      ..writeByte(7)
      ..write(obj.batsmanName)
      ..writeByte(8)
      ..write(obj.bowlerName)
      ..writeByte(9)
      ..write(obj.wicketType)
      ..writeByte(10)
      ..write(obj.timestamp)
      ..writeByte(11)
      ..write(obj.commentary);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BallAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
