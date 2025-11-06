import 'package:intl/intl.dart';

class FormatHelper {
  // Format overs display
  static String formatOvers(int overs, int balls) {
    return '$overs.$balls';
  }

  // Format decimal overs
  static String formatOversDecimal(double overs) {
    return overs.toStringAsFixed(1);
  }

  // Format run rate
  static String formatRunRate(double runRate) {
    return runRate.toStringAsFixed(2);
  }

  // Format score (e.g., "156/4")
  static String formatScore(int runs, int wickets) {
    return '$runs/$wickets';
  }

  // Format date
  static String formatDate(DateTime date) {
    return DateFormat('dd MMM yyyy').format(date);
  }

  // Format time
  static String formatTime(DateTime time) {
    return DateFormat('hh:mm a').format(time);
  }

  // Format date and time
  static String formatDateTime(DateTime dateTime) {
    return DateFormat('dd MMM yyyy, hh:mm a').format(dateTime);
  }

  // Format duration
  static String formatDuration(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    
    if (hours > 0) {
      return '${hours}h ${minutes}m';
    }
    return '${minutes}m';
  }

  // Format strike rate
  static String formatStrikeRate(double strikeRate) {
    return strikeRate.toStringAsFixed(2);
  }

  // Format percentage
  static String formatPercentage(double percentage) {
    return '${percentage.toStringAsFixed(1)}%';
  }

  // Get ball description
  static String getBallDescription(int runs, {
    bool isWicket = false,
    bool isWide = false,
    bool isNoBall = false,
    bool isBye = false,
    bool isLegBye = false,
  }) {
    if (isWicket) return 'W';
    if (isWide) return 'WD+$runs';
    if (isNoBall) return 'NB+$runs';
    if (isBye) return '${runs}b';
    if (isLegBye) return '${runs}lb';
    return runs.toString();
  }

  // Get over summary
  static String getOverSummary(List<String> balls) {
    return balls.join(' | ');
  }

  // Generate commentary
  static String generateCommentary(int runs, {
    bool isWicket = false,
    bool isWide = false,
    bool isNoBall = false,
  }) {
    if (isWicket) {
      return 'OUT! Wicket falls!';
    }
    if (isWide) {
      return 'Wide ball! $runs extra runs.';
    }
    if (isNoBall) {
      return 'No ball! Free hit next.';
    }
    
    switch (runs) {
      case 0:
        return 'Dot ball. Good bowling!';
      case 1:
        return 'Single taken.';
      case 2:
        return 'Two runs added.';
      case 3:
        return 'Three runs!';
      case 4:
        return 'FOUR! Brilliant shot!';
      case 6:
        return 'SIX! What a maximum!';
      default:
        return '$runs runs scored.';
    }
  }

  // Calculate required run rate
  static double calculateRequiredRunRate({
    required int targetRuns,
    required int currentRuns,
    required int ballsRemaining,
  }) {
    if (ballsRemaining <= 0) return 0.0;
    final runsNeeded = targetRuns - currentRuns;
    return (runsNeeded / ballsRemaining) * 6;
  }

  // Get match result
  static String getMatchResult({
    required String teamA,
    required String teamB,
    required int teamAScore,
    required int teamAWickets,
    required int teamBScore,
    required int teamBWickets,
    bool teamBCompleted = true,
  }) {
    if (teamAScore > teamBScore) {
      if (teamBCompleted) {
        final runsDiff = teamAScore - teamBScore;
        return '$teamA won by $runsDiff runs';
      }
    } else if (teamBScore > teamAScore) {
      final wicketsRemaining = 10 - teamBWickets;
      return '$teamB won by $wicketsRemaining wickets';
    }
    return 'Match Tied';
  }
}
