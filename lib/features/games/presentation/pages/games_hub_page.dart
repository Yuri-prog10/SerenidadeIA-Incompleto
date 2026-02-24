import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serenidadeia/core/theme/theme.dart';
import 'package:serenidadeia/core/constants/constants.dart';
import 'package:serenidadeia/features/games/presentation/pages/breathing_bubble_game.dart';
import 'package:serenidadeia/features/games/presentation/pages/color_harmony_game.dart';
import 'package:serenidadeia/features/games/presentation/pages/gratitude_garden_game.dart';
import 'package:serenidadeia/features/games/presentation/pages/zen_tetris_game.dart';
import 'package:serenidadeia/features/games/presentation/pages/memory_calm_game.dart';
import 'package:serenidadeia/features/games/presentation/pages/puzzle_flow_game.dart';

class GamesHubPage extends ConsumerWidget {
  const GamesHubPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final games = [
      {
        'title': 'Zen Tetris',
        'emoji': '🧩',
        'description': 'Tetris relaxante sem pressão de tempo',
        'color': AppColors.lavandaPrimary,
        'benefits': ['Concentração', 'Resolução de problemas', 'Relaxamento'],
        'featured': true,
        'page': const ZenTetrisGame(),
      },
      {
        'title': 'Memory Calm',
        'emoji': '🧠',
        'description': 'Jogo da memória com temas zen',
        'color': AppColors.bluSerene,
        'benefits': ['Memória', 'Atenção plena', 'Paciência'],
        'featured': true,
        'page': const MemoryCalmGame(),
      },
      {
        'title': 'Puzzle Flow',
        'emoji': '🔲',
        'description': 'Quebra-cabeça deslizante relaxante',
        'color': AppColors.mentaGreen,
        'benefits': ['Lógica', 'Calma', 'Foco'],
        'featured': true,
        'page': const PuzzleFlowGame(),
      },
      {
        'title': 'Breathing Bubbles',
        'emoji': '🫧',
        'description': 'Estoure bolhas no ritmo da respiração',
        'color': const Color(0xFF9EC8D8),
        'benefits': ['Controle respiratório', 'Foco', 'Calma'],
        'featured': false,
        'page': const BreathingBubbleGame(),
      },
      {
        'title': 'Color Harmony',
        'emoji': '🎨',
        'description': 'Combine cores para criar harmonia',
        'color': const Color(0xFFB8A3D4),
        'benefits': ['Mindfulness', 'Foco visual', 'Relaxamento'],
        'featured': false,
        'page': const ColorHarmonyGame(),
      },
      {
        'title': 'Jardim da Gratidão',
        'emoji': '🌱',
        'description': 'Cultive gratidão e veja seu jardim crescer',
        'color': AppColors.mentaGreen,
        'benefits': ['Gratidão', 'Positividade', 'Bem-estar'],
        'featured': false,
        'page': const GratitudeGardenGame(),
      },
    ];

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.lavandaLight.withOpacity(0.3),
              AppColors.bluSereneLight.withOpacity(0.3),
              AppColors.mentaGreenLight.withOpacity(0.3),
            ],
          ),
        ),
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Header
              Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back),
                  ),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.lavandaPrimary.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(Icons.videogame_asset,
                        size: 32, color: AppColors.lavandaPrimary),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Jogos Terapêuticos',
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        Text(
                          '6 jogos disponíveis',
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(color: AppColors.greyMedium),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Info card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.mentaGreen.withOpacity(0.1),
                  borderRadius: AppTheme.radiusMedium,
                  border:
                      Border.all(color: AppColors.mentaGreen.withOpacity(0.3)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.lightbulb_outline,
                        color: AppColors.mentaGreen),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Jogos REAIS para relaxamento e diversão',
                        style: const TextStyle(
                            color: AppColors.mentaGreen,
                            fontWeight: FontWeight.w500),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Games grid
              ...games.asMap().entries.map((entry) {
                final index = entry.key;
                final game = entry.value;

                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  child: _buildGameCard(
                    context,
                    title: game['title'] as String,
                    emoji: game['emoji'] as String,
                    description: game['description'] as String,
                    color: game['color'] as Color,
                    benefits: game['benefits'] as List<String>,
                    featured: game['featured'] as bool,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => game['page'] as Widget),
                      );
                    },
                  ),
                )
                    .animate(delay: (index * 100).ms)
                    .fadeIn()
                    .slideX(begin: -0.2, end: 0);
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGameCard(
    BuildContext context, {
    required String title,
    required String emoji,
    required String description,
    required Color color,
    required List<String> benefits,
    required bool featured,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: AppTheme.radiusMedium,
          boxShadow: featured
              ? [
                  BoxShadow(
                    color: color.withOpacity(0.4),
                    blurRadius: 20,
                    spreadRadius: 2,
                  )
                ]
              : AppTheme.defaultShadow,
          border: Border.all(
            color: color.withOpacity(featured ? 0.6 : 0.3),
            width: featured ? 3 : 2,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Center(
                    child: Text(emoji, style: const TextStyle(fontSize: 32)),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            title,
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: color,
                                ),
                          ),
                          if (featured) ...[
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: color,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Text(
                                'NOVO',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(description,
                          style: Theme.of(context).textTheme.bodyMedium),
                    ],
                  ),
                ),
                Icon(Icons.arrow_forward_ios, color: color, size: 20),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: benefits.map((benefit) {
                return Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: color.withOpacity(0.3)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.check_circle, size: 14, color: color),
                      const SizedBox(width: 4),
                      Text(
                        benefit,
                        style: TextStyle(
                            fontSize: 12,
                            color: color,
                            fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
