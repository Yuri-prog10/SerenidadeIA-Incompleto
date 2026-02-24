/// Modelo para desafios diários

import 'package:flutter/material.dart';

enum ChallengeType {
  gratitude,
  kindness,
  mindfulness,
  movement,
  social,
  selfCare
}

class DailyChallenge {
  final String id;
  final String title;
  final String description;
  final ChallengeType type;
  final IconData icon;
  final Color color;
  final int points;
  final bool isCompleted;
  final DateTime? completedAt;

  DailyChallenge({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.icon,
    required this.color,
    required this.points,
    this.isCompleted = false,
    this.completedAt,
  });

  DailyChallenge copyWith({
    String? id,
    String? title,
    String? description,
    ChallengeType? type,
    IconData? icon,
    Color? color,
    int? points,
    bool? isCompleted,
    DateTime? completedAt,
  }) {
    return DailyChallenge(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      type: type ?? this.type,
      icon: icon ?? this.icon,
      color: color ?? this.color,
      points: points ?? this.points,
      isCompleted: isCompleted ?? this.isCompleted,
      completedAt: completedAt ?? this.completedAt,
    );
  }
}
