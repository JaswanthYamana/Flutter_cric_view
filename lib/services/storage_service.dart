import 'package:hive_flutter/hive_flutter.dart';
import '../models/match.dart';

class StorageService {
  static const String _matchesBox = 'matches';
  static const String _currentMatchKey = 'current_match';

  static Future<void> initialize() async {
    await Hive.initFlutter();
    
    // Register adapters (will be generated)
    // Hive.registerAdapter(BallAdapter());
    // Hive.registerAdapter(PlayerAdapter());
    // Hive.registerAdapter(InningsAdapter());
    // Hive.registerAdapter(MatchAdapter());
    
    await Hive.openBox<Match>(_matchesBox);
  }

  static Box<Match> get _matches => Hive.box<Match>(_matchesBox);

  // Save current match
  static Future<void> saveCurrentMatch(Match match) async {
    await _matches.put(_currentMatchKey, match);
  }

  // Get current match
  static Match? getCurrentMatch() {
    return _matches.get(_currentMatchKey);
  }

  // Save match to history
  static Future<void> saveMatchToHistory(Match match) async {
    await _matches.put(match.id, match);
  }

  // Get all matches
  static List<Match> getAllMatches() {
    return _matches.values
        .where((match) => match.id != _currentMatchKey)
        .toList()
      ..sort((a, b) => b.startTime.compareTo(a.startTime));
  }

  // Delete match
  static Future<void> deleteMatch(String matchId) async {
    await _matches.delete(matchId);
  }

  // Clear current match
  static Future<void> clearCurrentMatch() async {
    await _matches.delete(_currentMatchKey);
  }

  // Clear all data
  static Future<void> clearAllData() async {
    await _matches.clear();
  }
}
