import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serenidadeia/core/theme/theme.dart';
import 'package:serenidadeia/features/meditation/data/models/meditation_model.dart';

final meditationsProvider = Provider<List<Meditation>>((ref) {
  return [
    Meditation(
      id: 'calm_anxiety',
      title: 'Acalme sua Ansiedade',
      description: 'Meditação guiada para reduzir ansiedade e tensão',
      durationMinutes: 10,
      category: MeditationCategory.anxiety,
      icon: Icons.favorite,
      color: AppColors.lavandaPrimary,
      benefits: [
        'Reduz ansiedade',
        'Acalma a mente',
        'Diminui tensão muscular',
      ],
    ),
    Meditation(
      id: 'deep_sleep',
      title: 'Sono Profundo',
      description: 'Prepare-se para uma noite de sono restaurador',
      durationMinutes: 15,
      category: MeditationCategory.sleep,
      icon: Icons.nightlight,
      color: const Color(0xFF9EC8D8),
      benefits: [
        'Melhora qualidade do sono',
        'Relaxamento profundo',
        'Reduz insônia',
      ],
    ),
    Meditation(
      id: 'morning_energy',
      title: 'Energia Matinal',
      description: 'Comece o dia com clareza e foco',
      durationMinutes: 5,
      category: MeditationCategory.focus,
      icon: Icons.wb_sunny,
      color: const Color(0xFFF7DC6F),
      benefits: [
        'Aumenta energia',
        'Melhora foco',
        'Clareza mental',
      ],
    ),
    Meditation(
      id: 'gratitude_practice',
      title: 'Prática de Gratidão',
      description: 'Cultive sentimentos de gratidão e bem-estar',
      durationMinutes: 8,
      category: MeditationCategory.gratitude,
      icon: Icons.emoji_emotions,
      color: AppColors.mentaGreen,
      benefits: [
        'Aumenta felicidade',
        'Cultiva gratidão',
        'Melhora humor',
      ],
    ),
    Meditation(
      id: 'box_breathing',
      title: 'Respiração em Caixa',
      description: 'Técnica de respiração para calma instantânea',
      durationMinutes: 7,
      category: MeditationCategory.breathing,
      icon: Icons.air,
      color: AppColors.bluSerene,
      benefits: [
        'Calma imediata',
        'Regula sistema nervoso',
        'Reduz stress',
      ],
    ),
    Meditation(
      id: 'body_scan',
      title: 'Escaneamento Corporal',
      description: 'Relaxe cada parte do seu corpo progressivamente',
      durationMinutes: 12,
      category: MeditationCategory.anxiety,
      icon: Icons.self_improvement,
      color: const Color(0xFFDDA0DD),
      benefits: [
        'Relaxamento profundo',
        'Consciência corporal',
        'Libera tensões',
      ],
    ),
  ];
});

final currentMeditationProvider = StateProvider<Meditation?>((ref) => null);

final meditationTimerProvider = StateProvider<int>((ref) => 0);

final isMeditatingProvider = StateProvider<bool>((ref) => false);
