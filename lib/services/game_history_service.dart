import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class GameResult {
  final String winner; // 'X', 'O', or 'Draw'
  final DateTime timestamp;
  final int xScore;
  final int oScore;

  GameResult({
    required this.winner,
    required this.timestamp,
    required this.xScore,
    required this.oScore,
  });

  Map<String, dynamic> toJson() => {
        'winner': winner,
        'timestamp': timestamp.toIso8601String(),
        'xScore': xScore,
        'oScore': oScore,
      };

  factory GameResult.fromJson(Map<String, dynamic> json) => GameResult(
        winner: json['winner'] as String,
        timestamp: DateTime.parse(json['timestamp'] as String),
        xScore: json['xScore'] as int,
        oScore: json['oScore'] as int,
      );
}

class GameHistoryService {
  static const String _historyKey = 'game_history';

  Future<void> saveGameResult(GameResult result) async {
    final prefs = await SharedPreferences.getInstance();
    final history = await getGameHistory();
    history.insert(0, result); // Add to beginning

    // Keep only last 50 games
    if (history.length > 50) {
      history.removeRange(50, history.length);
    }

    final historyJson = history.map((r) => r.toJson()).toList();
    await prefs.setString(_historyKey, jsonEncode(historyJson));
  }

  Future<List<GameResult>> getGameHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final historyJson = prefs.getString(_historyKey);

    if (historyJson == null) {
      return [];
    }

    try {
      final List<dynamic> decoded = jsonDecode(historyJson);
      return decoded.map((json) => GameResult.fromJson(json as Map<String, dynamic>)).toList();
    } catch (e) {
      return [];
    }
  }

  Future<void> clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_historyKey);
  }
}

