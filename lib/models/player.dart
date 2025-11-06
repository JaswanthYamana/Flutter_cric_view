import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

part 'player.g.dart';

@HiveType(typeId: 1)
class Player extends Equatable {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final int runs;

  @HiveField(3)
  final int ballsFaced;

  @HiveField(4)
  final int fours;

  @HiveField(5)
  final int sixes;

  @HiveField(6)
  final bool isOut;

  @HiveField(7)
  final String? dismissalType;

  const Player({
    required this.id,
    required this.name,
    this.runs = 0,
    this.ballsFaced = 0,
    this.fours = 0,
    this.sixes = 0,
    this.isOut = false,
    this.dismissalType,
  });

  double get strikeRate {
    if (ballsFaced == 0) return 0.0;
    return (runs / ballsFaced) * 100;
  }

  Player copyWith({
    String? id,
    String? name,
    int? runs,
    int? ballsFaced,
    int? fours,
    int? sixes,
    bool? isOut,
    String? dismissalType,
  }) {
    return Player(
      id: id ?? this.id,
      name: name ?? this.name,
      runs: runs ?? this.runs,
      ballsFaced: ballsFaced ?? this.ballsFaced,
      fours: fours ?? this.fours,
      sixes: sixes ?? this.sixes,
      isOut: isOut ?? this.isOut,
      dismissalType: dismissalType ?? this.dismissalType,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        runs,
        ballsFaced,
        fours,
        sixes,
        isOut,
        dismissalType,
      ];
}
