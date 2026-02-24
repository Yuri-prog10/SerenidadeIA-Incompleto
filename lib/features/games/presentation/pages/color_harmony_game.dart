/// COLOR HARMONY GAME
/// Jogo terapêutico: Combine cores para criar harmonia visual
/// Promove mindfulness através de foco visual e escolhas conscientes

import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serenidadeia/core/theme/theme.dart';
import 'package:serenidadeia/core/constants/constants.dart';

class ColorHarmonyGame extends ConsumerStatefulWidget {
  const ColorHarmonyGame({Key? key}) : super(key: key);

  @override
  ConsumerState<ColorHarmonyGame> createState() => _ColorHarmonyGameState();
}

class _ColorHarmonyGameState extends ConsumerState<ColorHarmonyGame> {
  final Random _random = Random();
  Timer? _gameTimer;

  List<Color> _palette = [];
  Color? _targetColor;
  int _score = 0;
  int _level = 1;
  int _timeLeft = 60;
  bool _isPlaying = false;
  int _streak = 0;

  // Paletas harmoniosas pré-definidas
  final List<List<Color>> _harmonies = [
    // Sunset
    [
      Color(0xFFFF6B6B),
      Color(0xFFFFE66D),
      Color(0xFFFF8C42),
      Color(0xFFFF4E50)
    ],
    // Ocean
    [
      Color(0xFF4ECDC4),
      Color(0xFF1A535C),
      Color(0xFF6FFFE9),
      Color(0xFF0B7A75)
    ],
    // Forest
    [
      Color(0xFF52B788),
      Color(0xFF40916C),
      Color(0xFF2D6A4F),
      Color(0xFF1B4332)
    ],
    // Lavender Dreams
    [
      Color(0xFFB39DDB),
      Color(0xFF9575CD),
      Color(0xFF7E57C2),
      Color(0xFF673AB7)
    ],
    // Peachy
    [
      Color(0xFFFFADAD),
      Color(0xFFFFD6A5),
      Color(0xFFFDFFB6),
      Color(0xFFCAFFBF)
    ],
    // Sky Blue
    [
      Color(0xFF89CFF0),
      Color(0xFF5DADE2),
      Color(0xFF3498DB),
      Color(0xFF2874A6)
    ],
    // Rose Gold
    [
      Color(0xFFFFB6C1),
      Color(0xFFFFDAB9),
      Color(0xFFFFC0CB),
      Color(0xFFFFE4E1)
    ],
    // Mint Fresh
    [
      Color(0xFF98FF98),
      Color(0xFF77DD77),
      Color(0xFF3EB489),
      Color(0xFF50C878)
    ],
  ];

  @override
  void dispose() {
    _gameTimer?.cancel();
    super.dispose();
  }

  void _startGame() {
    setState(() {
      _isPlaying = true;
      _score = 0;
      _level = 1;
      _timeLeft = 60;
      _streak = 0;
    });

    _generateRound();

    _gameTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _timeLeft--;
      });

      if (_timeLeft <= 0) {
        _endGame();
      }
    });
  }

  void _generateRound() {
    final harmony = _harmonies[_random.nextInt(_harmonies.length)];
    setState(() {
      _targetColor = harmony[_random.nextInt(harmony.length)];
      _palette = [...harmony]..shuffle();

      // Add some wrong colors to make it challenging
      if (_level > 1) {
        final wrongColors = _getWrongColors(harmony);
        _palette.addAll(wrongColors);
        _palette.shuffle();
      }
    });
  }

  List<Color> _getWrongColors(List<Color> correct) {
    final wrong = <Color>[];
    final allColors = _harmonies.expand((h) => h).toList();

    for (var i = 0; i < min(_level, 4); i++) {
      Color wrongColor;
      do {
        wrongColor = allColors[_random.nextInt(allColors.length)];
      } while (correct.contains(wrongColor) || wrong.contains(wrongColor));
      wrong.add(wrongColor);
    }

    return wrong;
  }

  void _selectColor(Color color) {
    if (!_isPlaying) return;

    final harmony = _harmonies.firstWhere(
      (h) => h.contains(_targetColor),
      orElse: () => [],
    );

    if (harmony.contains(color)) {
      // Correct!
      setState(() {
        _score += (10 * _level) + (_streak * 5);
        _streak++;

        if (_streak % 3 == 0) {
          _level++;
          _timeLeft += 10; // Bonus time
        }
      });

      _showFeedback(true);

      Future.delayed(const Duration(milliseconds: 500), () {
        if (_isPlaying) {
          _generateRound();
        }
      });
    } else {
      // Wrong
      setState(() {
        _streak = 0;
        _score = max(0, _score - 5);
      });
      _showFeedback(false);
    }
  }

  void _showFeedback(bool correct) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          correct
              ? [
                  'Perfeito!',
                  'Harmônico!',
                  'Lindo!',
                  'Excelente!'
                ][_random.nextInt(4)]
              : ['Ops!', 'Tente outra!', 'Quase!'][_random.nextInt(3)],
          textAlign: TextAlign.center,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor:
            correct ? AppColors.mentaGreen : AppColors.coralWarning,
        duration: const Duration(milliseconds: 800),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: AppTheme.radiusMedium),
        margin: const EdgeInsets.all(AppConstants.paddingMedium),
      ),
    );
  }

  void _endGame() {
    _gameTimer?.cancel();
    setState(() {
      _isPlaying = false;
    });

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: AppTheme.radiusMedium),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.palette,
              size: 64,
              color: AppColors.lavandaPrimary,
            )
                .animate(onPlay: (controller) => controller.repeat())
                .shimmer(duration: 1500.ms),
            const SizedBox(height: AppConstants.paddingMedium),
            Text(
              'Jogo Finalizado!',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: AppConstants.paddingSmall),
            Text(
              'Você alcançou o nível $_level',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: AppConstants.paddingMedium),
            Container(
              padding: const EdgeInsets.all(AppConstants.paddingMedium),
              decoration: BoxDecoration(
                color: AppColors.lavandaPrimary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Row(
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
                  const SizedBox(height: 8),
                  Text(
                    'Maior sequência: $_streak',
                    style: Theme.of(context).textTheme.bodyMedium,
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
        title: const Text('🎨 Color Harmony'),
        centerTitle: true,
        actions: [
          if (_isPlaying)
            IconButton(
              onPressed: _endGame,
              icon: const Icon(Icons.stop),
              tooltip: 'Parar',
            ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.lavandaLight.withOpacity(0.3),
              AppColors.mentaLight.withOpacity(0.3),
              AppColors.bluLight.withOpacity(0.3),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Stats bar
              if (_isPlaying)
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
                      _buildStat(Icons.timer, 'Tempo', '$_timeLeft s',
                          AppColors.coralWarning),
                      _buildStat(Icons.star, 'Pontos', _score.toString(),
                          AppColors.lavandaPrimary),
                      _buildStat(Icons.trending_up, 'Nível', _level.toString(),
                          AppColors.mentaGreen),
                      _buildStat(Icons.local_fire_department, 'Streak',
                          _streak.toString(), AppColors.peachSecondary),
                    ],
                  ),
                ),

              const Spacer(),

              // Target color
              if (_isPlaying && _targetColor != null)
                Column(
                  children: [
                    Text(
                      'Encontre cores harmônicas com:',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    const SizedBox(height: AppConstants.paddingMedium),
                    Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        color: _targetColor,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: _targetColor!.withOpacity(0.6),
                            blurRadius: 30,
                            spreadRadius: 10,
                          ),
                        ],
                      ),
                    )
                        .animate(onPlay: (controller) => controller.repeat())
                        .scale(
                          duration: 2000.ms,
                          begin: const Offset(0.95, 0.95),
                          end: const Offset(1.05, 1.05),
                        )
                        .then()
                        .scale(
                          duration: 2000.ms,
                          begin: const Offset(1.05, 1.05),
                          end: const Offset(0.95, 0.95),
                        ),
                  ],
                ),

              const Spacer(),

              // Color palette
              if (_isPlaying)
                Padding(
                  padding: const EdgeInsets.all(AppConstants.paddingLarge),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      mainAxisSpacing: 16,
                      crossAxisSpacing: 16,
                    ),
                    itemCount: _palette.length,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () => _selectColor(_palette[index]),
                        child: Container(
                          decoration: BoxDecoration(
                            color: _palette[index],
                            borderRadius: AppTheme.radiusMedium,
                            boxShadow: [
                              BoxShadow(
                                color: _palette[index].withOpacity(0.4),
                                blurRadius: 15,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                        )
                            .animate()
                            .fadeIn(delay: (index * 100).ms)
                            .scale(delay: (index * 100).ms),
                      );
                    },
                  ),
                ),

              // Start screen
              if (!_isPlaying)
                Expanded(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.palette,
                          size: 100,
                          color: AppColors.lavandaPrimary,
                        )
                            .animate(
                                onPlay: (controller) => controller.repeat())
                            .shimmer(duration: 2000.ms),
                        const SizedBox(height: AppConstants.paddingLarge),
                        Text(
                          'Color Harmony',
                          style: Theme.of(context)
                              .textTheme
                              .headlineLarge
                              ?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        const SizedBox(height: AppConstants.paddingSmall),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: AppConstants.paddingXLarge),
                          child: Text(
                            'Encontre cores que criam harmonia visual\nPratique mindfulness através das cores',
                            style: Theme.of(context).textTheme.bodyLarge,
                            textAlign: TextAlign.center,
                          ),
                        ),
                        const SizedBox(height: AppConstants.paddingXLarge),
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
                ),

              const SizedBox(height: AppConstants.paddingMedium),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStat(IconData icon, String label, String value, Color color) {
    return Column(
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(height: 4),
        Text(
          value,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: color,
              ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.greyMedium,
              ),
        ),
      ],
    );
  }
}
