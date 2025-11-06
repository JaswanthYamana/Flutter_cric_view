import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';
import 'ball.dart';

part 'innings.g.dart';

@HiveType(typeId: 2)
class Innings extends Equatable {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String teamName;

  @HiveField(2)
  final List<Ball> balls;

  @HiveField(3)
  final int wickets;

  @HiveField(4)
  final int totalOvers;

  @HiveField(5)
  final DateTime startTime;

  @HiveField(6)
  final DateTime? endTime;

  const Innings({
    required this.id,
    required this.teamName,
    this.balls = const [],
    this.wickets = 0,
    this.totalOvers = 20,
    required this.startTime,
    this.endTime,
  });

  int get totalRuns {
    return balls.fold(0, (sum, ball) => sum + ball.totalRuns);
  }

  int get validBalls {
    return balls.where((ball) => ball.isValidBall).length;
  }

  int get currentOvers {
    return validBalls ~/ 6;
  }

  int get currentBalls {
    return validBalls % 6;
  }

  double get currentOversDecimal {
    return currentOvers + (currentBalls / 10);
  }

  double get runRate {
    if (validBalls == 0) return 0.0;
    return (totalRuns / validBalls) * 6;
  }

  double get projectedScore {
    if (validBalls == 0) return 0.0;
    return runRate * totalOvers;
  }

  int get extras {
    return balls.where((ball) => ball.isExtra).length;
  }

  int get fours {
    return balls.where((ball) => ball.runs == 4 && !ball.isExtra).length;
  }

  int get sixes {
    return balls.where((ball) => ball.runs == 6 && !ball.isExtra).length;
  }

  bool get isCompleted {
    return wickets >= 10 || currentOvers >= totalOvers;
  }

  Innings copyWith({
    String? id,
    String? teamName,
    List<Ball>? balls,
    int? wickets,
    int? totalOvers,
    DateTime? startTime,
    DateTime? endTime,
  }) {
    return Innings(
      id: id ?? this.id,
      teamName: teamName ?? this.teamName,
      balls: balls ?? this.balls,
      wickets: wickets ?? this.wickets,
      totalOvers: totalOvers ?? this.totalOvers,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
    );
  }

  @override
  List<Object?> get props => [
        id,
        teamName,
        balls,
        wickets,
        totalOvers,
        startTime,
        endTime,
      ];
}
