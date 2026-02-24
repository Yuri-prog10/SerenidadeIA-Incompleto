/// Modelo para meditações guiadas

import 'package:flutter/material.dart';

enum MeditationCategory { anxiety, sleep, focus, gratitude, breathing }

class Meditation {
  final String id;
  final String title;
  final String description;
  final int durationMinutes;
  final MeditationCategory category;
  final IconData icon;
  final Color color;
  final List<String> benefits;
  final String audioUrl; // Para implementação futura

  Meditation({
    required this.id,
    required this.title,
    required this.description,
    required this.durationMinutes,
    required this.category,
    required this.icon,
    required this.color,
    required this.benefits,
    this.audioUrl = '',
  });

  String get categoryName {
    switch (category) {
      case MeditationCategory.anxiety:
        return 'Ansiedade';
      case MeditationCategory.sleep:
        return 'Sono';
      case MeditationCategory.focus:
        return 'Foco';
      case MeditationCategory.gratitude:
        return 'Gratidão';
      case MeditationCategory.breathing:
        return 'Respiração';
    }
  }
}
