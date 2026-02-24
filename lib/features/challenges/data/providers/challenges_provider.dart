import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serenidadeia/core/theme/theme.dart';
import 'package:serenidadeia/features/challenges/data/models/challenge_model.dart';

class DailyChallengesNotifier extends StateNotifier<List<DailyChallenge>> {
  DailyChallengesNotifier() : super(_generateDailyChallenges());

  static List<DailyChallenge> _generateDailyChallenges() {
    final allChallenges = [
      DailyChallenge(
        id: 'gratitude_1',
        title: 'Lista de Gratidão',
        description: 'Escreva 3 coisas pelas quais você é grato hoje',
        type: ChallengeType.gratitude,
        icon: Icons.favorite,
        color: const Color(0xFFFFB6C1),
        points: 10,
      ),
      DailyChallenge(
        id: 'gratitude_2',
        title: 'Agradeça alguém',
        description: 'Envie uma mensagem de agradecimento para alguém',
        type: ChallengeType.gratitude,
        icon: Icons.mail_outline,
        color: const Color(0xFFFFB6C1),
        points: 15,
      ),

      // Kindness challenges
      DailyChallenge(
        id: 'kindness_1',
        title: 'Ato de Bondade',
        description: 'Faça algo gentil por alguém sem esperar nada em troca',
        type: ChallengeType.kindness,
        icon: Icons.volunteer_activism,
        color: AppColors.mentaGreen,
        points: 20,
      ),
      DailyChallenge(
        id: 'kindness_2',
        title: 'Elogio Sincero',
        description: 'Dê um elogio genuíno para alguém',
        type: ChallengeType.kindness,
        icon: Icons.thumb_up,
        color: AppColors.mentaGreen,
        points: 10,
      ),

      // Mindfulness challenges
      DailyChallenge(
        id: 'mindfulness_1',
        title: '5 Minutos de Meditação',
        description: 'Medite por pelo menos 5 minutos',
        type: ChallengeType.mindfulness,
        icon: Icons.self_improvement,
        color: AppColors.lavandaPrimary,
        points: 15,
      ),
      DailyChallenge(
        id: 'mindfulness_2',
        title: 'Respiração Consciente',
        description: 'Pratique 3 ciclos de respiração 4-7-8',
        type: ChallengeType.mindfulness,
        icon: Icons.air,
        color: AppColors.lavandaPrimary,
        points: 10,
      ),
      DailyChallenge(
        id: 'mindfulness_3',
        title: 'Momento Presente',
        description: 'Pare e observe 5 coisas ao seu redor com atenção plena',
        type: ChallengeType.mindfulness,
        icon: Icons.visibility,
        color: AppColors.lavandaPrimary,
        points: 10,
      ),

      // Movement challenges
      DailyChallenge(
        id: 'movement_1',
        title: 'Caminhada de 10 minutos',
        description: 'Dê uma volta ao ar livre por 10 minutos',
        type: ChallengeType.movement,
        icon: Icons.directions_walk,
        color: const Color(0xFF98D8C8),
        points: 15,
      ),
      DailyChallenge(
        id: 'movement_2',
        title: 'Alongamento',
        description: 'Faça 5 minutos de alongamento',
        type: ChallengeType.movement,
        icon: Icons.accessibility_new,
        color: const Color(0xFF98D8C8),
        points: 10,
      ),

      // Social challenges
      DailyChallenge(
        id: 'social_1',
        title: 'Conexão Genuína',
        description: 'Tenha uma conversa significativa com alguém',
        type: ChallengeType.social,
        icon: Icons.chat_bubble_outline,
        color: AppColors.bluSerene,
        points: 15,
      ),
      DailyChallenge(
        id: 'social_2',
        title: 'Ligue para alguém',
        description: 'Ligue (não mande mensagem) para um amigo ou familiar',
        type: ChallengeType.social,
        icon: Icons.phone,
        color: AppColors.bluSerene,
        points: 20,
      ),

      // Self-care challenges
      DailyChallenge(
        id: 'selfcare_1',
        title: 'Tempo para você',
        description: 'Reserve 15 minutos para fazer algo que você gosta',
        type: ChallengeType.selfCare,
        icon: Icons.spa,
        color: const Color(0xFFDDA0DD),
        points: 15,
      ),
      DailyChallenge(
        id: 'selfcare_2',
        title: 'Hidratação',
        description: 'Beba pelo menos 2 litros de água hoje',
        type: ChallengeType.selfCare,
        icon: Icons.local_drink,
        color: const Color(0xFFDDA0DD),
        points: 10,
      ),
      DailyChallenge(
        id: 'selfcare_3',
        title: 'Sem Telas antes de Dormir',
        description: 'Desligue dispositivos 30 minutos antes de dormir',
        type: ChallengeType.selfCare,
        icon: Icons.bedtime,
        color: const Color(0xFFDDA0DD),
        points: 15,
      ),
    ];

    // Retorna 3 desafios aleatórios
    allChallenges.shuffle();
    return allChallenges.take(3).toList();
  }

  /// Marca um desafio como completo
  void completeChallenge(String id) {
    state = state.map((challenge) {
      if (challenge.id == id && !challenge.isCompleted) {
        return challenge.copyWith(
          isCompleted: true,
          completedAt: DateTime.now(),
        );
      }
      return challenge;
    }).toList();
  }

  /// Recarrega os desafios (novo dia)
  void refreshChallenges() {
    state = _generateDailyChallenges();
  }

  /// Retorna total de pontos ganhos hoje
  int get todayPoints => state
      .where((c) => c.isCompleted)
      .fold(0, (total, challenge) => total + challenge.points);

  /// Retorna número de desafios completados
  int get completedCount => state.where((c) => c.isCompleted).length;
}

final dailyChallengesProvider =
    StateNotifierProvider<DailyChallengesNotifier, List<DailyChallenge>>(
  (ref) => DailyChallengesNotifier(),
);

final totalPointsProvider = StateProvider<int>((ref) => 0);
