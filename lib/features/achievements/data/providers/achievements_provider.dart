/// Gerencia conquistas e progresso do usuário

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serenidadeia/features/achievements/data/models/achievement_model.dart';

class AchievementsNotifier extends StateNotifier<List<Achievement>> {
  AchievementsNotifier() : super(_initialAchievements);

  static final List<Achievement> _initialAchievements = [
    // Mood Achievements
    Achievement(
      id: 'first_mood',
      title: '🎭 Primeiro Passo',
      description: 'Registre seu primeiro humor',
      icon: Icons.emoji_emotions,
      color: const Color(0xFFFFD700),
      type: AchievementType.mood,
      targetValue: 1,
    ),
    Achievement(
      id: 'mood_master',
      title: '🎨 Mestre das Emoções',
      description: 'Registre 30 humores',
      icon: Icons.psychology,
      color: const Color(0xFFB8A3D4),
      type: AchievementType.mood,
      targetValue: 30,
    ),

    // Breathing Achievements
    Achievement(
      id: 'first_breath',
      title: '🌬️ Primeira Respiração',
      description: 'Complete 1 exercício de respiração',
      icon: Icons.air,
      color: const Color(0xFFA8D5BA),
      type: AchievementType.breathing,
      targetValue: 1,
    ),
    Achievement(
      id: 'breathing_guru',
      title: '🧘 Guru da Respiração',
      description: 'Complete 50 exercícios de respiração',
      icon: Icons.self_improvement,
      color: const Color(0xFF9EC8D8),
      type: AchievementType.breathing,
      targetValue: 50,
    ),

    // Journal Achievements
    Achievement(
      id: 'first_journal',
      title: '📖 Primeira Página',
      description: 'Escreva sua primeira entrada no diário',
      icon: Icons.menu_book,
      color: const Color(0xFFFFB6C1),
      type: AchievementType.journal,
      targetValue: 1,
    ),
    Achievement(
      id: 'journal_writer',
      title: '✍️ Escritor Dedicado',
      description: 'Escreva 20 entradas no diário',
      icon: Icons.edit_note,
      color: const Color(0xFFDDA0DD),
      type: AchievementType.journal,
      targetValue: 20,
    ),

    // Meditation Achievements
    Achievement(
      id: 'first_meditation',
      title: '🕉️ Primeira Meditação',
      description: 'Complete sua primeira meditação',
      icon: Icons.spa,
      color: const Color(0xFF98D8C8),
      type: AchievementType.meditation,
      targetValue: 1,
    ),
    Achievement(
      id: 'meditation_master',
      title: '🌟 Mestre Zen',
      description: 'Complete 40 meditações',
      icon: Icons.emoji_objects,
      color: const Color(0xFFF7DC6F),
      type: AchievementType.meditation,
      targetValue: 40,
    ),

    // Streak Achievements
    Achievement(
      id: 'streak_3',
      title: '🔥 Sequência de 3 dias',
      description: 'Use o app por 3 dias consecutivos',
      icon: Icons.local_fire_department,
      color: const Color(0xFFFF6B6B),
      type: AchievementType.streak,
      targetValue: 3,
    ),
    Achievement(
      id: 'streak_7',
      title: '⚡ Semana Completa',
      description: 'Use o app por 7 dias consecutivos',
      icon: Icons.bolt,
      color: const Color(0xFFFF8C42),
      type: AchievementType.streak,
      targetValue: 7,
    ),
    Achievement(
      id: 'streak_30',
      title: '💎 Mestre da Consistência',
      description: 'Use o app por 30 dias consecutivos',
      icon: Icons.diamond,
      color: const Color(0xFF4ECDC4),
      type: AchievementType.streak,
      targetValue: 30,
    ),

    // Chat Achievements
    Achievement(
      id: 'first_chat',
      title: '💬 Primeira Conversa',
      description: 'Converse com o Mentor IA',
      icon: Icons.chat_bubble,
      color: const Color(0xFF95E1D3),
      type: AchievementType.chat,
      targetValue: 1,
    ),
    Achievement(
      id: 'chat_friend',
      title: '🤖 Amigo da IA',
      description: 'Tenha 25 conversas com o Mentor',
      icon: Icons.smart_toy,
      color: const Color(0xFFAA96DA),
      type: AchievementType.chat,
      targetValue: 25,
    ),
  ];

  /// Incrementa o progresso de uma conquista específica
  void incrementProgress(AchievementType type, {int amount = 1}) {
    state = state.map((achievement) {
      if (achievement.type == type && !achievement.isUnlocked) {
        final newProgress = achievement.currentProgress + amount;
        final shouldUnlock = newProgress >= achievement.targetValue;

        return achievement.copyWith(
          currentProgress: newProgress,
          isUnlocked: shouldUnlock,
          unlockedAt: shouldUnlock ? DateTime.now() : null,
        );
      }
      return achievement;
    }).toList();
  }

  /// Desbloqueia uma conquista específica por ID
  void unlockAchievement(String id) {
    state = state.map((achievement) {
      if (achievement.id == id && !achievement.isUnlocked) {
        return achievement.copyWith(
          isUnlocked: true,
          currentProgress: achievement.targetValue,
          unlockedAt: DateTime.now(),
        );
      }
      return achievement;
    }).toList();
  }

  /// Retorna o total de conquistas desbloqueadas
  int get unlockedCount => state.where((a) => a.isUnlocked).length;

  /// Retorna o total de conquistas
  int get totalCount => state.length;

  /// Retorna a porcentagem de conclusão
  double get completionPercentage => (unlockedCount / totalCount * 100);
}

final achievementsProvider =
    StateNotifierProvider<AchievementsNotifier, List<Achievement>>(
  (ref) => AchievementsNotifier(),
);

final achievementsStatsProvider = Provider<Map<String, dynamic>>((ref) {
  final achievements = ref.watch(achievementsProvider);
  final unlocked = achievements.where((a) => a.isUnlocked).length;
  final total = achievements.length;

  return {
    'unlocked': unlocked,
    'total': total,
    'percentage': (unlocked / total * 100).toStringAsFixed(0),
    'recentlyUnlocked':
        achievements.where((a) => a.isUnlocked && a.unlockedAt != null).toList()
          ..sort((a, b) => b.unlockedAt!.compareTo(a.unlockedAt!)),
  };
});
