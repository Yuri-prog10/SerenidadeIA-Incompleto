/// Gerencia estatísticas e métricas do usuário

import 'package:flutter_riverpod/flutter_riverpod.dart';

final statisticsProvider = Provider<Map<String, dynamic>>((ref) {
  return {
    'currentStreak': 7,
    'longestStreak': 12,
    'totalMoods': 45,
    'totalBreathing': 23,
    'totalMeditationMinutes': 180,
    'totalJournalEntries': 15,
    'moodTrend': 'up', // 'up', 'down', 'stable'
    'weeklyActivity': [3, 5, 2, 7, 4, 6, 5], // Últimos 7 dias
    'moodHistory': [
      {'date': '08/01', 'mood': 4}, // 😊
      {'date': '09/01', 'mood': 3}, // 🙂
      {'date': '10/01', 'mood': 5}, // 😊
      {'date': '11/01', 'mood': 4}, // 😊
      {'date': '12/01', 'mood': 4}, // 😊
      {'date': '13/01', 'mood': 5}, // 😊
      {'date': 'Hoje', 'mood': 4}, // 😊
    ],
  };
});

final userStatsProvider = StateProvider<Map<String, int>>((ref) {
  return {
    'moodCount': 0,
    'breathingCount': 0,
    'meditationCount': 0,
    'journalCount': 0,
    'chatCount': 0,
    'streakDays': 0,
  };
});
