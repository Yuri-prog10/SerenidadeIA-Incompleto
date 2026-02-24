/// BREATHING BUBBLE GAME
/// Jogo terapêutico: Estoure bolhas no ritmo da respiração
/// Ajuda a praticar respiração consciente de forma divertida

import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serenidadeia/core/theme/theme.dart';
import 'package:serenidadeia/core/constants/constants.dart';

class BreathingBubbleGame extends ConsumerStatefulWidget {
  const BreathingBubbleGame({Key? key}) : super(key: key);

  @override
  ConsumerState<BreathingBubbleGame> createState() =>
      _BreathingBubbleGameState();
}

class _BreathingBubbleGameState extends ConsumerState<BreathingBubbleGame> {
  final List<Bubble> _bubbles = [];
  final Random _random = Random();
  Timer? _bubbleTimer;
  Timer? _breathTimer;

  int _score = 0;
  int _breathPhase = 0; // 0: inhale, 1: exhale
  bool _isPlaying = false;
  int _breathCount = 0;

  final List<String> _breathInstructions = ['Inspire...', 'Expire...'];
  final List<Color> _breathColors = [AppColors.bluSerene, AppColors.mentaGreen];

  @override
  void dispose() {
    _bubbleTimer?.cancel();
    _breathTimer?.cancel();
    super.dispose();
  }

  void _startGame() {
    setState(() {
      _isPlaying = true;
      _score = 0;
      _breathCount = 0;
      _breathPhase = 0;
      _bubbles.clear();
    });

    // Spawn bubbles
    _bubbleTimer = Timer.periodic(const Duration(milliseconds: 800), (timer) {
      if (_bubbles.length < 8) {
        _addBubble();
      }
    });

    // Breath cycle timer (4 seconds inhale, 4 seconds exhale)
    _breathTimer = Timer.periodic(const Duration(seconds: 4), (timer) {
      setState(() {
        _breathPhase = (_breathPhase + 1) % 2;
        if (_breathPhase == 0) {
          _breathCount++;
        }
      });
    });
  }

  void _addBubble() {
    final size = _random.nextDouble() * 40 + 30;
    final x = _random.nextDouble() * (MediaQuery.of(context).size.width - 100);
    final y = MediaQuery.of(context).size.height - 100;

    setState(() {
      _bubbles.add(Bubble(
        id: DateTime.now().millisecondsSinceEpoch,
        x: x,
        y: y,
        size: size,
        color: _breathColors[_breathPhase],
      ));
    });

    // Remove bubble after 5 seconds
    Future.delayed(const Duration(seconds: 5), () {
      setState(() {
        _bubbles.removeWhere((b) => b.id == _bubbles.first.id);
      });
    });
  }

  void _popBubble(Bubble bubble) {
    setState(() {
      _bubbles.remove(bubble);
      _score += 10;
    });
  }

  void _stopGame() {
    _bubbleTimer?.cancel();
    _breathTimer?.cancel();
    setState(() {
      _isPlaying = false;
    });

    _showResultsDialog();
  }

  void _showResultsDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: AppTheme.radiusMedium),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.celebration,
              size: 64,
              color: AppColors.lavandaPrimary,
            )
                .animate(onPlay: (controller) => controller.repeat())
                .shake(duration: 500.ms, hz: 2),
            const SizedBox(height: AppConstants.paddingMedium),
            Text(
              'Parabéns!',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: AppConstants.paddingSmall),
            Text(
              'Você completou $_breathCount ciclos de respiração',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppConstants.paddingMedium),
            Container(
              padding: const EdgeInsets.all(AppConstants.paddingMedium),
              decoration: BoxDecoration(
                color: AppColors.lavandaPrimary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.star, color: AppColors.lavandaPrimary),
                  const SizedBox(width: 8),
                  Text(
                    '$_score pontos',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColors.lavandaPrimary,
                        ),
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
        title: const Text('🫧 Breathing Bubbles'),
        centerTitle: true,
        actions: [
          if (_isPlaying)
            IconButton(
              onPressed: _stopGame,
              icon: const Icon(Icons.stop),
              tooltip: 'Parar',
            ),
        ],
      ),
      body: Stack(
        children: [
          // Background gradient
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  _breathColors[_breathPhase].withOpacity(0.1),
                  Colors.white,
                ],
              ),
            ),
          ),

          // Game area
          if (_isPlaying)
            Stack(
              children: _bubbles.map((bubble) {
                return AnimatedPositioned(
                  duration: const Duration(seconds: 5),
                  curve: Curves.easeInOut,
                  left: bubble.x,
                  bottom: MediaQuery.of(context).size.height - 200,
                  child: GestureDetector(
                    onTap: () => _popBubble(bubble),
                    child: Container(
                      width: bubble.size,
                      height: bubble.size,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            bubble.color.withOpacity(0.6),
                            bubble.color.withOpacity(0.3),
                            Colors.white.withOpacity(0.1),
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: bubble.color.withOpacity(0.4),
                            blurRadius: 20,
                            spreadRadius: 5,
                          ),
                        ],
                      ),
                    )
                        .animate(onPlay: (controller) => controller.repeat())
                        .scale(
                          duration: 2000.ms,
                          begin: const Offset(0.9, 0.9),
                          end: const Offset(1.1, 1.1),
                        )
                        .then()
                        .scale(
                          duration: 2000.ms,
                          begin: const Offset(1.1, 1.1),
                          end: const Offset(0.9, 0.9),
                        ),
                  ),
                );
              }).toList(),
            ),

          // UI Overlay
          SafeArea(
            child: Column(
              children: [
                // Score and breath counter
                Container(
                  margin: const EdgeInsets.all(AppConstants.paddingMedium),
                  padding: const EdgeInsets.all(AppConstants.paddingMedium),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.9),
                    borderRadius: AppTheme.radiusMedium,
                    boxShadow: AppTheme.defaultShadow,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStatItem(Icons.star, 'Pontos', _score.toString()),
                      _buildStatItem(
                          Icons.air, 'Respirações', _breathCount.toString()),
                    ],
                  ),
                ),

                const Spacer(),

                // Breath instruction
                if (_isPlaying)
                  Container(
                    margin: const EdgeInsets.all(AppConstants.paddingLarge),
                    padding: const EdgeInsets.all(AppConstants.paddingXLarge),
                    decoration: BoxDecoration(
                      color: _breathColors[_breathPhase].withOpacity(0.2),
                      borderRadius: AppTheme.radiusLarge,
                      border: Border.all(
                        color: _breathColors[_breathPhase],
                        width: 3,
                      ),
                    ),
                    child: Column(
                      children: [
                        Icon(
                          _breathPhase == 0
                              ? Icons.arrow_upward
                              : Icons.arrow_downward,
                          size: 48,
                          color: _breathColors[_breathPhase],
                        )
                            .animate(
                                onPlay: (controller) => controller.repeat())
                            .moveY(
                              duration: 2000.ms,
                              begin: 0,
                              end: _breathPhase == 0 ? -10 : 10,
                            )
                            .then()
                            .moveY(
                              duration: 2000.ms,
                              begin: _breathPhase == 0 ? -10 : 10,
                              end: 0,
                            ),
                        const SizedBox(height: AppConstants.paddingSmall),
                        Text(
                          _breathInstructions[_breathPhase],
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: _breathColors[_breathPhase],
                              ),
                        ),
                        const SizedBox(height: AppConstants.paddingSmall),
                        Text(
                          'Estoure as bolhas ${_breathPhase == 0 ? 'azuis' : 'verdes'}!',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ).animate().fadeIn().scale(),

                // Start button
                if (!_isPlaying)
                  Container(
                    margin: const EdgeInsets.all(AppConstants.paddingXLarge),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.bubble_chart,
                          size: 80,
                          color: AppColors.lavandaPrimary,
                        )
                            .animate(
                                onPlay: (controller) => controller.repeat())
                            .shimmer(duration: 2000.ms),
                        const SizedBox(height: AppConstants.paddingLarge),
                        Text(
                          'Breathing Bubbles',
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        const SizedBox(height: AppConstants.paddingSmall),
                        Text(
                          'Estoure bolhas no ritmo da sua respiração',
                          style: Theme.of(context).textTheme.bodyLarge,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppConstants.paddingLarge),
                        ElevatedButton.icon(
                          onPressed: _startGame,
                          icon: const Icon(Icons.play_arrow, size: 32),
                          label: const Text(
                            'Começar',
                            style: TextStyle(fontSize: 20),
                          ),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppConstants.paddingXLarge,
                              vertical: AppConstants.paddingMedium,
                            ),
                            backgroundColor: AppColors.lavandaPrimary,
                          ),
                        )
                            .animate()
                            .scale(duration: 600.ms, curve: Curves.elasticOut),
                      ],
                    ),
                  ),

                const SizedBox(height: AppConstants.paddingXLarge),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, color: AppColors.lavandaPrimary),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.greyMedium,
                  ),
            ),
            Text(
              value,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.lavandaPrimary,
                  ),
            ),
          ],
        ),
      ],
    );
  }
}

class Bubble {
  final int id;
  final double x;
  final double y;
  final double size;
  final Color color;

  Bubble({
    required this.id,
    required this.x,
    required this.y,
    required this.size,
    required this.color,
  });
}
