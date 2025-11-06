import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

part 'ball.g.dart';

@HiveType(typeId: 0)
class Ball extends Equatable {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final int runs;

  @HiveField(2)
  final bool isWicket;

  @HiveField(3)
  final bool isWide;

  @HiveField(4)
  final bool isNoBall;

  @HiveField(5)
  final bool isBye;

  @HiveField(6)
  final bool isLegBye;

  @HiveField(7)
  final String? batsmanName;

  @HiveField(8)
  final String? bowlerName;

  @HiveField(9)
  final String? wicketType;

  @HiveField(10)
  final DateTime timestamp;

  @HiveField(11)
  final String? commentary;

  const Ball({
    required this.id,
    required this.runs,
    this.isWicket = false,
    this.isWide = false,
    this.isNoBall = false,
    this.isBye = false,
    this.isLegBye = false,
    this.batsmanName,
    this.bowlerName,
    this.wicketType,
    required this.timestamp,
    this.commentary,
  });

  bool get isExtra => isWide || isNoBall;
  
  bool get isValidBall => !isWide && !isNoBall;

  int get totalRuns {
    int total = runs;
    if (isWide || isNoBall) total += 1;
    return total;
  }

  Ball copyWith({
    String? id,
    int? runs,
    bool? isWicket,
    bool? isWide,
    bool? isNoBall,
    bool? isBye,
    bool? isLegBye,
    String? batsmanName,
    String? bowlerName,
    String? wicketType,
    DateTime? timestamp,
    String? commentary,
  }) {
    return Ball(
      id: id ?? this.id,
      runs: runs ?? this.runs,
      isWicket: isWicket ?? this.isWicket,
      isWide: isWide ?? this.isWide,
      isNoBall: isNoBall ?? this.isNoBall,
      isBye: isBye ?? this.isBye,
      isLegBye: isLegBye ?? this.isLegBye,
      batsmanName: batsmanName ?? this.batsmanName,
      bowlerName: bowlerName ?? this.bowlerName,
      wicketType: wicketType ?? this.wicketType,
      timestamp: timestamp ?? this.timestamp,
      commentary: commentary ?? this.commentary,
    );
  }

  @override
  List<Object?> get props => [
        id,
        runs,
        isWicket,
        isWide,
        isNoBall,
        isBye,
        isLegBye,
        batsmanName,
        bowlerName,
        wicketType,
        timestamp,
        commentary,
      ];
}
