import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../models/match.dart';
import '../models/innings.dart';
import '../models/ball.dart';
import '../services/storage_service.dart';

final matchProvider = StateNotifierProvider<MatchNotifier, Match?>((ref) {
  return MatchNotifier();
});

class MatchNotifier extends StateNotifier<Match?> {
  MatchNotifier() : super(null) {
    _loadCurrentMatch();
  }

  final _uuid = const Uuid();

  void _loadCurrentMatch() {
    final match = StorageService.getCurrentMatch();
    state = match;
  }

  void createNewMatch({
    required String teamA,
    required String teamB,
    String? matchTitle,
    int oversPerInnings = 20,
  }) {
    final match = Match(
      id: _uuid.v4(),
      matchTitle: matchTitle ?? '$teamA vs $teamB',
      teamA: teamA,
      teamB: teamB,
      startTime: DateTime.now(),
      oversPerInnings: oversPerInnings,
    );
    state = match;
    StorageService.saveCurrentMatch(match);
  }

  void startInnings(String teamName) {
    if (state == null) return;

    final innings = Innings(
      id: _uuid.v4(),
      teamName: teamName,
      startTime: DateTime.now(),
      totalOvers: state!.oversPerInnings,
    );

    if (state!.innings1 == null) {
      state = state!.copyWith(innings1: innings);
    } else {
      state = state!.copyWith(innings2: innings);
    }
    StorageService.saveCurrentMatch(state!);
  }

  void addBall({
    required int runs,
    bool isWicket = false,
    bool isWide = false,
    bool isNoBall = false,
    bool isBye = false,
    bool isLegBye = false,
    String? wicketType,
    String? commentary,
  }) {
    if (state == null) return;

    final currentInnings = state!.currentInnings;
    if (currentInnings == null || currentInnings.isCompleted) return;

    final ball = Ball(
      id: _uuid.v4(),
      runs: runs,
      isWicket: isWicket,
      isWide: isWide,
      isNoBall: isNoBall,
      isBye: isBye,
      isLegBye: isLegBye,
      wicketType: wicketType,
      timestamp: DateTime.now(),
      commentary: commentary,
    );

    final updatedBalls = [...currentInnings.balls, ball];
    final updatedWickets = isWicket ? currentInnings.wickets + 1 : currentInnings.wickets;

    final updatedInnings = currentInnings.copyWith(
      balls: updatedBalls,
      wickets: updatedWickets,
    );

    if (state!.innings1?.id == currentInnings.id) {
      state = state!.copyWith(innings1: updatedInnings);
    } else {
      state = state!.copyWith(innings2: updatedInnings);
    }

    StorageService.saveCurrentMatch(state!);
  }

  void undoLastBall() {
    if (state == null) return;

    final currentInnings = state!.currentInnings;
    if (currentInnings == null || currentInnings.balls.isEmpty) return;

    final lastBall = currentInnings.balls.last;
    final updatedBalls = currentInnings.balls.sublist(0, currentInnings.balls.length - 1);
    final updatedWickets = lastBall.isWicket 
        ? currentInnings.wickets - 1 
        : currentInnings.wickets;

    final updatedInnings = currentInnings.copyWith(
      balls: updatedBalls,
      wickets: updatedWickets,
    );

    if (state!.innings1?.id == currentInnings.id) {
      state = state!.copyWith(innings1: updatedInnings);
    } else {
      state = state!.copyWith(innings2: updatedInnings);
    }

    StorageService.saveCurrentMatch(state!);
  }

  void completeMatch({String? winner}) {
    if (state == null) return;

    state = state!.copyWith(
      isCompleted: true,
      endTime: DateTime.now(),
      winner: winner,
    );
    
    StorageService.saveMatchToHistory(state!);
    StorageService.saveCurrentMatch(state!);
  }

  void resetMatch() {
    state = null;
    StorageService.clearCurrentMatch();
  }

  void endInnings() {
    if (state == null) return;

    final currentInnings = state!.currentInnings;
    if (currentInnings == null) return;

    final updatedInnings = currentInnings.copyWith(
      endTime: DateTime.now(),
    );

    if (state!.innings1?.id == currentInnings.id) {
      state = state!.copyWith(innings1: updatedInnings);
    } else {
      state = state!.copyWith(innings2: updatedInnings);
    }

    StorageService.saveCurrentMatch(state!);
  }
}

// Provider for match history
final matchHistoryProvider = Provider<List<Match>>((ref) {
  return StorageService.getAllMatches();
});
