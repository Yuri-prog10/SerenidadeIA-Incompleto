/// Timer visual e controles para meditação

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serenidadeia/core/theme/theme.dart';
import 'package:serenidadeia/core/constants/constants.dart';
import 'package:serenidadeia/features/meditation/data/providers/meditation_provider.dart';

class MeditationPlayerPage extends ConsumerStatefulWidget {
  const MeditationPlayerPage({Key? key}) : super(key: key);

  @override
  ConsumerState<MeditationPlayerPage> createState() =>
      _MeditationPlayerPageState();
}

class _MeditationPlayerPageState extends ConsumerState<MeditationPlayerPage> {
  Timer? _timer;
  bool _isPlaying = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final meditation = ref.read(currentMeditationProvider);
      if (meditation != null) {
        ref.read(meditationTimerProvider.notifier).state =
            meditation.durationMinutes * 60;
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _togglePlayPause() {
    setState(() {
      _isPlaying = !_isPlaying;
    });

    if (_isPlaying) {
      _startTimer();
    } else {
      _timer?.cancel();
    }
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      final currentTime = ref.read(meditationTimerProvider);
      if (currentTime > 0) {
        ref.read(meditationTimerProvider.notifier).state = currentTime - 1;
      } else {
        _timer?.cancel();
        setState(() {
          _isPlaying = false;
        });
        _showCompletionDialog();
      }
    });
  }

  void _showCompletionDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: AppTheme.radiusMedium,
        ),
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
              'Você completou sua meditação',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Close dialog
              Navigator.pop(context); // Close player
            },
            child: const Text('Concluir'),
          ),
        ],
      ),
    );
  }

  String _formatTime(int seconds) {
    final minutes = seconds ~/ 60;
    final remainingSeconds = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final meditation = ref.watch(currentMeditationProvider);
    final timeRemaining = ref.watch(meditationTimerProvider);

    if (meditation == null) {
      return const Scaffold(
        body: Center(child: Text('Nenhuma meditação selecionada')),
      );
    }

    final progress = 1 - (timeRemaining / (meditation.durationMinutes * 60));

    return Scaffold(
      appBar: AppBar(
        title: Text(meditation.title),
        centerTitle: true,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              meditation.color.withOpacity(0.1),
              Colors.white,
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppConstants.paddingLarge),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Top section
                Column(
                  children: [
                    Icon(
                      meditation.icon,
                      size: 64,
                      color: meditation.color,
                    )
                        .animate(onPlay: (controller) => controller.repeat())
                        .shimmer(
                            duration: 2000.ms,
                            color: meditation.color.withOpacity(0.5)),
                    const SizedBox(height: AppConstants.paddingMedium),
                    Text(
                      meditation.title,
                      style:
                          Theme.of(context).textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppConstants.paddingSmall),
                    Text(
                      meditation.description,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.greyMedium,
                          ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),

                // Timer circle
                Stack(
                  alignment: Alignment.center,
                  children: [
                    // Progress circle
                    SizedBox(
                      width: 280,
                      height: 280,
                      child: CircularProgressIndicator(
                        value: progress,
                        strokeWidth: 12,
                        backgroundColor: meditation.color.withOpacity(0.2),
                        valueColor:
                            AlwaysStoppedAnimation<Color>(meditation.color),
                      ),
                    ),

                    // Time text
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          _formatTime(timeRemaining),
                          style: Theme.of(context)
                              .textTheme
                              .displayLarge
                              ?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: meditation.color,
                              ),
                        ),
                        Text(
                          _isPlaying ? 'Meditando...' : 'Pausado',
                          style:
                              Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    color: AppColors.greyMedium,
                                  ),
                        ),
                      ],
                    ),
                  ],
                ).animate().scale(duration: 600.ms, curve: Curves.elasticOut),

                // Controls
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Reset button
                    IconButton(
                      onPressed: () {
                        _timer?.cancel();
                        setState(() {
                          _isPlaying = false;
                        });
                        ref.read(meditationTimerProvider.notifier).state =
                            meditation.durationMinutes * 60;
                      },
                      icon: const Icon(Icons.refresh),
                      iconSize: 32,
                      color: AppColors.greyMedium,
                    ),

                    const SizedBox(width: AppConstants.paddingXLarge),

                    // Play/Pause button
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: meditation.color.withOpacity(0.3),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: FloatingActionButton.large(
                        onPressed: _togglePlayPause,
                        backgroundColor: meditation.color,
                        child: Icon(
                          _isPlaying ? Icons.pause : Icons.play_arrow,
                          size: 48,
                          color: Colors.white,
                        ),
                      ),
                    )
                        .animate(target: _isPlaying ? 1 : 0)
                        .scale(duration: 300.ms, curve: Curves.elasticOut),

                    const SizedBox(width: AppConstants.paddingXLarge),

                    // Forward button
                    IconButton(
                      onPressed: () {
                        final newTime = timeRemaining - 60;
                        if (newTime > 0) {
                          ref.read(meditationTimerProvider.notifier).state =
                              newTime;
                        }
                      },
                      icon: const Icon(Icons.forward_30),
                      iconSize: 32,
                      color: AppColors.greyMedium,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
