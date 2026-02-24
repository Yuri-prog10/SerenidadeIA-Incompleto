/// PUZZLE FLOW - QUEBRA-CABEÇA DESLIZANTE
/// Sliding puzzle clássico com imagens zen:
/// - Múltiplas imagens relaxantes
/// - Diferentes tamanhos (3x3, 4x4, 5x5)
/// - Contador de movimentos
/// - Animações suaves

import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serenidadeia/core/theme/theme.dart';
import 'package:serenidadeia/core/constants/constants.dart';

class PuzzleTile {
  final int correctPosition;
  int currentPosition;
  final String emoji;

  PuzzleTile({
    required this.correctPosition,
    required this.currentPosition,
    required this.emoji,
  });

  bool get isCorrect => correctPosition == currentPosition;
}

enum PuzzleTheme {
  zen('☯️', 'Zen', ['☯️', '🕉️', '☮️', '🧘', '🕊️', '🪷', '🎋', '🗿', '⛩️']),
  nature(
      '🌿', 'Natureza', ['🌿', '🍃', '🌾', '🌳', '🌲', '🍀', '🌱', '🎍', '🌴']),
  flowers(
      '🌸', 'Flores', ['🌸', '🌺', '🌻', '🌷', '🌹', '💐', '🏵️', '🌼', '🥀']),
  ocean('🌊', 'Oceano', ['🌊', '🐠', '🐋', '🦈', '🐙', '🦭', '🐚', '🪸', '⛵']);

  final String icon;
  final String name;
  final List<String> emojis;
  const PuzzleTheme(this.icon, this.name, this.emojis);
}

class PuzzleFlowGame extends ConsumerStatefulWidget {
  const PuzzleFlowGame({Key? key}) : super(key: key);

  @override
  ConsumerState<PuzzleFlowGame> createState() => _PuzzleFlowGameState();
}

class _PuzzleFlowGameState extends ConsumerState<PuzzleFlowGame> {
  List<PuzzleTile?> tiles = [];
  int gridSize = 3;
  int moves = 0;
  bool isPlaying = false;
  PuzzleTheme selectedTheme = PuzzleTheme.zen;

  @override
  void initState() {
    super.initState();
  }

  void _startGame() {
    setState(() {
      moves = 0;
      isPlaying = true;
      _generatePuzzle();
    });
  }

  void _generatePuzzle() {
    final emojis = selectedTheme.emojis;
    tiles = [];

    for (int i = 0; i < gridSize * gridSize - 1; i++) {
      tiles.add(PuzzleTile(
        correctPosition: i,
        currentPosition: i,
        emoji: emojis[i % emojis.length],
      ));
    }
    tiles.add(null); // Empty space

    // Shuffle with valid moves only
    _shufflePuzzle();
  }

  void _shufflePuzzle() {
    final random = Random();
    for (int i = 0; i < 100; i++) {
      final emptyIndex = tiles.indexOf(null);
      final validMoves = _getValidMoves(emptyIndex);
      if (validMoves.isNotEmpty) {
        final moveIndex = validMoves[random.nextInt(validMoves.length)];
        _swapTiles(emptyIndex, moveIndex, countMove: false);
      }
    }
  }

  List<int> _getValidMoves(int emptyIndex) {
    final validMoves = <int>[];
    final row = emptyIndex ~/ gridSize;
    final col = emptyIndex % gridSize;

    // Up
    if (row > 0) validMoves.add(emptyIndex - gridSize);
    // Down
    if (row < gridSize - 1) validMoves.add(emptyIndex + gridSize);
    // Left
    if (col > 0) validMoves.add(emptyIndex - 1);
    // Right
    if (col < gridSize - 1) validMoves.add(emptyIndex + 1);

    return validMoves;
  }

  void _swapTiles(int index1, int index2, {bool countMove = true}) {
    setState(() {
      final temp = tiles[index1];
      tiles[index1] = tiles[index2];
      tiles[index2] = temp;

      if (tiles[index1] != null) {
        tiles[index1]!.currentPosition = index1;
      }
      if (tiles[index2] != null) {
        tiles[index2]!.currentPosition = index2;
      }

      if (countMove) {
        moves++;
        _checkWin();
      }
    });
  }

  void _onTileTap(int index) {
    if (tiles[index] == null) return;

    final emptyIndex = tiles.indexOf(null);
    final validMoves = _getValidMoves(emptyIndex);

    if (validMoves.contains(index)) {
      _swapTiles(index, emptyIndex);
    }
  }

  void _checkWin() {
    bool won = true;
    for (int i = 0; i < tiles.length - 1; i++) {
      if (tiles[i] == null || !tiles[i]!.isCorrect) {
        won = false;
        break;
      }
    }

    if (won) {
      Future.delayed(const Duration(milliseconds: 500), () {
        _showWinDialog();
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
            const Icon(Icons.emoji_events,
                    size: 64, color: AppColors.lavandaPrimary)
                .animate(onPlay: (controller) => controller.repeat())
                .rotate(duration: 2000.ms),
            const SizedBox(height: 16),
            Text(
              'Puzzle Completo!',
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('Você resolveu o quebra-cabeça!'),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.lavandaLight,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.touch_app, color: AppColors.lavandaPrimary),
                  const SizedBox(width: 8),
                  Text(
                    '$moves movimentos',
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold),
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
        title: const Text('🧩 Puzzle Flow'),
        centerTitle: true,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.bluSereneLight.withOpacity(0.3),
              AppColors.lavandaLight.withOpacity(0.3),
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
            const Icon(Icons.grid_on, size: 100, color: AppColors.bluSerene)
                .animate(onPlay: (controller) => controller.repeat())
                .shimmer(duration: 2000.ms),
            const SizedBox(height: 24),
            Text(
              'Puzzle Flow',
              style: Theme.of(context)
                  .textTheme
                  .headlineLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Quebra-cabeça deslizante relaxante\nOrganize as peças com calma',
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
              children: PuzzleTheme.values.map((theme) {
                final isSelected = selectedTheme == theme;
                return GestureDetector(
                  onTap: () => setState(() => selectedTheme = theme),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 12),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.bluSerene : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.bluSerene, width: 2),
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
                            color:
                                isSelected ? Colors.white : AppColors.bluSerene,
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

            // Size selection
            Text('Tamanho:',
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildSizeButton('3×3', 3),
                const SizedBox(width: 12),
                _buildSizeButton('4×4', 4),
                const SizedBox(width: 12),
                _buildSizeButton('5×5', 5),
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
                backgroundColor: AppColors.bluSerene,
              ),
            ).animate().scale(duration: 600.ms, curve: Curves.elasticOut),
          ],
        ),
      ),
    );
  }

  Widget _buildSizeButton(String label, int size) {
    final isSelected = gridSize == size;
    return GestureDetector(
      onTap: () => setState(() => gridSize = size),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.mentaGreen : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.mentaGreen, width: 2),
          boxShadow: isSelected ? AppTheme.defaultShadow : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : AppColors.mentaGreen,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }

  Widget _buildGameScreen() {
    return Column(
      children: [
        // Moves counter
        Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: AppTheme.radiusMedium,
            boxShadow: AppTheme.defaultShadow,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.touch_app, color: AppColors.bluSerene),
              const SizedBox(width: 8),
              Text(
                'Movimentos: $moves',
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),

        // Puzzle grid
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
                    mainAxisSpacing: 4,
                    crossAxisSpacing: 4,
                  ),
                  itemCount: tiles.length,
                  itemBuilder: (context, index) {
                    return _buildTile(index);
                  },
                ),
              ),
            ),
          ),
        ),

        // Hint button
        Padding(
          padding: const EdgeInsets.all(16),
          child: ElevatedButton.icon(
            onPressed: _startGame,
            icon: const Icon(Icons.refresh),
            label: const Text('Recomeçar'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTile(int index) {
    final tile = tiles[index];

    if (tile == null) {
      return Container(
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.3),
          borderRadius: BorderRadius.circular(8),
        ),
      );
    }

    final isCorrect = tile.isCorrect;

    return GestureDetector(
      onTap: () => _onTileTap(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: isCorrect ? AppColors.mentaGreenLight : Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: AppTheme.defaultShadow,
          border: isCorrect
              ? Border.all(color: AppColors.mentaGreen, width: 2)
              : null,
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                tile.emoji,
                style: TextStyle(
                  fontSize: gridSize == 3 ? 40 : (gridSize == 4 ? 32 : 24),
                ),
              ),
              if (gridSize <= 4)
                Text(
                  '${tile.correctPosition + 1}',
                  style: TextStyle(
                    fontSize: 10,
                    color: AppColors.greyMedium,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
