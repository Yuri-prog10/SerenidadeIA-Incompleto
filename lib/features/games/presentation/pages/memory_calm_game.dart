/// MEMORY CALM - JOGO DA MEMÓRIA RELAXANTE
/// Jogo da memória clássico com temas zen:
/// - Múltiplos temas (flores, animais, símbolos)
/// - Animações suaves
/// - Sem timer (modo relaxado)
/// - Dificuldades variadas

import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serenidadeia/core/theme/theme.dart';
import 'package:serenidadeia/core/constants/constants.dart';

class MemoryCard {
  final int id;
  final String emoji;
  bool isFlipped;
  bool isMatched;

  MemoryCard({
    required this.id,
    required this.emoji,
    this.isFlipped = false,
    this.isMatched = false,
  });
}

enum MemoryTheme {
  flowers('🌸', 'Flores'),
  animals('🦋', 'Animais'),
  zen('☯️', 'Zen'),
  nature('🌿', 'Natureza');

  final String icon;
  final String name;
  const MemoryTheme(this.icon, this.name);
}

class MemoryCalmGame extends ConsumerStatefulWidget {
  const MemoryCalmGame({Key? key}) : super(key: key);

  @override
  ConsumerState<MemoryCalmGame> createState() => _MemoryCalmGameState();
}

class _MemoryCalmGameState extends ConsumerState<MemoryCalmGame> {
  List<MemoryCard> cards = [];
  MemoryCard? firstCard;
  MemoryCard? secondCard;

  int moves = 0;
  int matches = 0;
  bool isChecking = false;
  bool isPlaying = false;

  MemoryTheme selectedTheme = MemoryTheme.flowers;
  int gridSize = 4; // 4x4 = 16 cards (8 pairs)

  final Map<MemoryTheme, List<String>> themeEmojis = {
    MemoryTheme.flowers: ['🌸', '🌺', '🌻', '🌷', '🌹', '💐', '🏵️', '🌼'],
    MemoryTheme.animals: ['🦋', '🐝', '🐞', '🦜', '🐢', '🐠', '🦎', '🐌'],
    MemoryTheme.zen: ['☯️', '🕉️', '☮️', '🧘', '🕊️', '🪷', '🎋', '🗿'],
    MemoryTheme.nature: ['🌿', '🍃', '🌾', '🌳', '🌲', '🍀', '🌱', '🎍'],
  };

  @override
  void initState() {
    super.initState();
  }

  void _startGame() {
    setState(() {
      moves = 0;
      matches = 0;
      isPlaying = true;
      _generateCards();
    });
  }

  void _generateCards() {
    final emojis = themeEmojis[selectedTheme]!;
    final pairsCount = (gridSize * gridSize) ~/ 2;

    List<MemoryCard> newCards = [];

    for (int i = 0; i < pairsCount; i++) {
      final emoji = emojis[i % emojis.length];
      newCards.add(MemoryCard(id: i * 2, emoji: emoji));
      newCards.add(MemoryCard(id: i * 2 + 1, emoji: emoji));
    }

    newCards.shuffle();
    cards = newCards;
  }

  void _onCardTap(int index) {
    if (isChecking || cards[index].isFlipped || cards[index].isMatched) {
      return;
    }

    setState(() {
      cards[index].isFlipped = true;

      if (firstCard == null) {
        firstCard = cards[index];
      } else if (secondCard == null) {
        secondCard = cards[index];
        moves++;
        _checkMatch();
      }
    });
  }

  void _checkMatch() {
    if (firstCard!.emoji == secondCard!.emoji) {
      // Match found!
      setState(() {
        cards[cards.indexOf(firstCard!)].isMatched = true;
        cards[cards.indexOf(secondCard!)].isMatched = true;
        matches++;
        firstCard = null;
        secondCard = null;
      });

      // Check if game is won
      if (matches == (gridSize * gridSize) ~/ 2) {
        Future.delayed(const Duration(milliseconds: 500), () {
          _showWinDialog();
        });
      }
    } else {
      // No match, flip back after delay
      isChecking = true;
      Future.delayed(const Duration(milliseconds: 1000), () {
        setState(() {
          cards[cards.indexOf(firstCard!)].isFlipped = false;
          cards[cards.indexOf(secondCard!)].isFlipped = false;
          firstCard = null;
          secondCard = null;
          isChecking = false;
        });
      });
    }
  }

  void _showWinDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: AppTheme.radiusMedium),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.celebration,
                    size: 64, color: AppColors.lavandaPrimary)
                .animate(onPlay: (controller) => controller.repeat())
                .shake(duration: 500.ms, hz: 2),
            const SizedBox(height: 16),
            Text(
              'Parabéns!',
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('Você completou o jogo!',
                style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.lavandaLight,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.touch_app,
                          color: AppColors.lavandaPrimary),
                      const SizedBox(width: 8),
                      Text(
                        '$moves movimentos',
                        style: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('Sair'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _startGame();
            },
            child: const Text('Jogar Novamente'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🧠 Memory Calm'),
        centerTitle: true,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.lavandaLight.withOpacity(0.3),
              AppColors.mentaGreenLight.withOpacity(0.3),
            ],
          ),
        ),
        child: SafeArea(
          child: !isPlaying ? _buildSetupScreen() : _buildGameScreen(),
        ),
      ),
    );
  }

  Widget _buildSetupScreen() {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.psychology,
                    size: 100, color: AppColors.lavandaPrimary)
                .animate(onPlay: (controller) => controller.repeat())
                .shimmer(duration: 2000.ms),
            const SizedBox(height: 24),
            Text(
              'Memory Calm',
              style: Theme.of(context)
                  .textTheme
                  .headlineLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Jogo da memória relaxante\nSem pressão de tempo',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 32),

            // Theme selection
            Text('Escolha um tema:',
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              alignment: WrapAlignment.center,
              children: MemoryTheme.values.map((theme) {
                final isSelected = selectedTheme == theme;
                return GestureDetector(
                  onTap: () => setState(() => selectedTheme = theme),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 12),
                    decoration: BoxDecoration(
                      color:
                          isSelected ? AppColors.lavandaPrimary : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: AppColors.lavandaPrimary,
                        width: 2,
                      ),
                      boxShadow: isSelected ? AppTheme.defaultShadow : null,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(theme.icon, style: const TextStyle(fontSize: 24)),
                        const SizedBox(width: 8),
                        Text(
                          theme.name,
                          style: TextStyle(
                            color: isSelected
                                ? Colors.white
                                : AppColors.lavandaPrimary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 32),

            // Difficulty selection
            Text('Dificuldade:',
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildDifficultyButton('Fácil', 3, '3×3'),
                const SizedBox(width: 12),
                _buildDifficultyButton('Médio', 4, '4×4'),
                const SizedBox(width: 12),
                _buildDifficultyButton('Difícil', 6, '6×6'),
              ],
            ),

            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: _startGame,
              icon: const Icon(Icons.play_arrow, size: 32),
              label: const Text('Começar', style: TextStyle(fontSize: 20)),
              style: ElevatedButton.styleFrom(
                padding:
                    const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                backgroundColor: AppColors.lavandaPrimary,
              ),
            ).animate().scale(duration: 600.ms, curve: Curves.elasticOut),
          ],
        ),
      ),
    );
  }

  Widget _buildDifficultyButton(String label, int size, String grid) {
    final isSelected = gridSize == size;
    return GestureDetector(
      onTap: () => setState(() => gridSize = size),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.mentaGreen : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.mentaGreen, width: 2),
          boxShadow: isSelected ? AppTheme.defaultShadow : null,
        ),
        child: Column(
          children: [
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : AppColors.mentaGreen,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              grid,
              style: TextStyle(
                color: isSelected ? Colors.white : AppColors.mentaGreen,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGameScreen() {
    return Column(
      children: [
        // Stats
        Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: AppTheme.radiusMedium,
            boxShadow: AppTheme.defaultShadow,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStatItem(Icons.touch_app, 'Movimentos', moves.toString()),
              Container(width: 1, height: 40, color: AppColors.greyLight),
              _buildStatItem(Icons.check_circle, 'Pares',
                  '$matches/${(gridSize * gridSize) ~/ 2}'),
            ],
          ),
        ),

        // Game grid
        Expanded(
          child: Center(
            child: AspectRatio(
              aspectRatio: 1,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: GridView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: gridSize,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                  ),
                  itemCount: cards.length,
                  itemBuilder: (context, index) {
                    return _buildCard(index);
                  },
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStatItem(IconData icon, String label, String value) {
    return Column(
      children: [
        Icon(icon, color: AppColors.lavandaPrimary),
        const SizedBox(height: 4),
        Text(value,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        Text(label,
            style: TextStyle(color: AppColors.greyMedium, fontSize: 12)),
      ],
    );
  }

  Widget _buildCard(int index) {
    final card = cards[index];
    final isFlipped = card.isFlipped || card.isMatched;

    return GestureDetector(
      onTap: () => _onCardTap(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        decoration: BoxDecoration(
          color: isFlipped
              ? (card.isMatched ? AppColors.mentaGreenLight : Colors.white)
              : AppColors.lavandaPrimary,
          borderRadius: BorderRadius.circular(12),
          boxShadow: AppTheme.defaultShadow,
          border: card.isMatched
              ? Border.all(color: AppColors.mentaGreen, width: 2)
              : null,
        ),
        child: Center(
          child: isFlipped
              ? Text(
                  card.emoji,
                  style: const TextStyle(fontSize: 40),
                ).animate().scale(duration: 300.ms, curve: Curves.elasticOut)
              : const Icon(Icons.help_outline, size: 40, color: Colors.white),
        ),
      ),
    );
  }
}
