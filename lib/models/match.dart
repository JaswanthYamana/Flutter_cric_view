import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';
import 'innings.dart';

part 'match.g.dart';

@HiveType(typeId: 3)
class Match extends Equatable {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String matchTitle;

  @HiveField(2)
  final String teamA;

  @HiveField(3)
  final String teamB;

  @HiveField(4)
  final Innings? innings1;

  @HiveField(5)
  final Innings? innings2;

  @HiveField(6)
  final DateTime startTime;

  @HiveField(7)
  final DateTime? endTime;

  @HiveField(8)
  final String? winner;

  @HiveField(9)
  final int oversPerInnings;

  @HiveField(10)
  final bool isCompleted;

  const Match({
    required this.id,
    required this.matchTitle,
    required this.teamA,
    required this.teamB,
    this.innings1,
    this.innings2,
    required this.startTime,
    this.endTime,
    this.winner,
    this.oversPerInnings = 20,
    this.isCompleted = false,
  });

  Innings? get currentInnings {
    if (innings1 == null) return null;
    if (innings1!.isCompleted && innings2 != null) return innings2;
    return innings1;
  }

  String get matchSummary {
    if (!isCompleted || winner == null) {
      return 'Match in progress';
    }
    return '$winner won the match';
  }

  Match copyWith({
    String? id,
    String? matchTitle,
    String? teamA,
    String? teamB,
    Innings? innings1,
    Innings? innings2,
    DateTime? startTime,
    DateTime? endTime,
    String? winner,
    int? oversPerInnings,
    bool? isCompleted,
  }) {
    return Match(
      id: id ?? this.id,
      matchTitle: matchTitle ?? this.matchTitle,
      teamA: teamA ?? this.teamA,
      teamB: teamB ?? this.teamB,
      innings1: innings1 ?? this.innings1,
      innings2: innings2 ?? this.innings2,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      winner: winner ?? this.winner,
      oversPerInnings: oversPerInnings ?? this.oversPerInnings,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  @override
  List<Object?> get props => [
        id,
        matchTitle,
        teamA,
        teamB,
        innings1,
        innings2,
        startTime,
        endTime,
        winner,
        oversPerInnings,
        isCompleted,
      ];
}
