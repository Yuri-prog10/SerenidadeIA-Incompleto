import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serenidadeia/core/theme/theme.dart';
import 'package:serenidadeia/core/constants/constants.dart';

class AmbientSound {
  final String id;
  final String name;
  final String emoji;
  final String description;
  final Color color;
  bool isPlaying;
  double volume;

  AmbientSound({
    required this.id,
    required this.name,
    required this.emoji,
    required this.description,
    required this.color,
    this.isPlaying = false,
    this.volume = 0.7,
  });
}

class SoundLibraryPage extends ConsumerStatefulWidget {
  const SoundLibraryPage({Key? key}) : super(key: key);

  @override
  ConsumerState<SoundLibraryPage> createState() => _SoundLibraryPageState();
}

class _SoundLibraryPageState extends ConsumerState<SoundLibraryPage> {
  late List<AmbientSound> sounds;
  Timer? sleepTimer;
  int sleepMinutes = 30;
  bool timerActive = false;
  int remainingSeconds = 0;

  @override
  void initState() {
    super.initState();
    _initSounds();
  }

  @override
  void dispose() {
    sleepTimer?.cancel();
    super.dispose();
  }

  void _initSounds() {
    sounds = [
      AmbientSound(
        id: 'rain',
        name: 'Chuva',
        emoji: '🌧️',
        description: 'Chuva suave caindo',
        color: const Color(0xFF9EC8D8),
      ),
      AmbientSound(
        id: 'ocean',
        name: 'Ondas do Mar',
        emoji: '🌊',
        description: 'Ondas quebrando na praia',
        color: const Color(0xFF89CFF0),
      ),
      AmbientSound(
        id: 'forest',
        name: 'Floresta',
        emoji: '🌲',
        description: 'Sons da natureza',
        color: const Color(0xFFA8D5BA),
      ),
      AmbientSound(
        id: 'fire',
        name: 'Lareira',
        emoji: '🔥',
        description: 'Crepitar do fogo',
        color: const Color(0xFFFF8C42),
      ),
      AmbientSound(
        id: 'wind',
        name: 'Vento',
        emoji: '🍃',
        description: 'Brisa suave',
        color: const Color(0xFFB8E6D5),
      ),
      AmbientSound(
        id: 'birds',
        name: 'Pássaros',
        emoji: '🐦',
        description: 'Canto dos pássaros',
        color: const Color(0xFFFFD6A5),
      ),
      AmbientSound(
        id: 'thunder',
        name: 'Trovoada',
        emoji: '⛈️',
        description: 'Trovoada distante',
        color: const Color(0xFF666B7A),
      ),
      AmbientSound(
        id: 'stream',
        name: 'Riacho',
        emoji: '💧',
        description: 'Água corrente',
        color: const Color(0xFF9DD9F3),
      ),
      AmbientSound(
        id: 'night',
        name: 'Noite',
        emoji: '🌙',
        description: 'Sons noturnos',
        color: const Color(0xFF7B68A6),
      ),
      AmbientSound(
        id: 'cafe',
        name: 'Café',
        emoji: '☕',
        description: 'Ambiente de cafeteria',
        color: const Color(0xFFD4A574),
      ),
    ];
  }

  void _toggleSound(int index) {
    setState(() {
      sounds[index].isPlaying = !sounds[index].isPlaying;
    });

    if (sounds[index].isPlaying) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('🎵 ${sounds[index].name} reproduzindo'),
          duration: const Duration(seconds: 1),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: AppTheme.radiusMedium),
        ),
      );
    }
  }

  void _updateVolume(int index, double value) {
    setState(() {
      sounds[index].volume = value;
    });
  }

  void _startSleepTimer() {
    setState(() {
      timerActive = true;
      remainingSeconds = sleepMinutes * 60;
    });

    sleepTimer?.cancel();
    sleepTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        remainingSeconds--;

        if (remainingSeconds <= 0) {
          timer.cancel();
          timerActive = false;
          // Stop all sounds
          for (var sound in sounds) {
            sound.isPlaying = false;
          }

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('😴 Timer finalizado. Boa noite!'),
              backgroundColor: AppColors.lavandaPrimary,
            ),
          );
        }
      });
    });
  }

  void _cancelTimer() {
    sleepTimer?.cancel();
    setState(() {
      timerActive = false;
      remainingSeconds = 0;
    });
  }

  void _stopAllSounds() {
    setState(() {
      for (var sound in sounds) {
        sound.isPlaying = false;
      }
    });
  }

  String _formatTime(int seconds) {
    final minutes = seconds ~/ 60;
    final secs = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final playingCount = sounds.where((s) => s.isPlaying).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('🎵 Sons Relaxantes'),
        centerTitle: true,
        actions: [
          if (playingCount > 0)
            IconButton(
              onPressed: _stopAllSounds,
              icon: const Icon(Icons.stop_circle),
              tooltip: 'Parar tudo',
            ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.lavandaLight.withOpacity(0.3),
              AppColors.bluSereneLight.withOpacity(0.3),
            ],
          ),
        ),
        child: CustomScrollView(
          slivers: [
            // Header with playing status
            SliverToBoxAdapter(
              child: Container(
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.lavandaPrimary, AppColors.bluSerene],
                  ),
                  borderRadius: AppTheme.radiusMedium,
                  boxShadow: AppTheme.defaultShadow,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Sons Reproduzindo',
                          style: TextStyle(color: Colors.white, fontSize: 12),
                        ),
                        Text(
                          playingCount.toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    if (playingCount > 0)
                      const Icon(Icons.music_note,
                              size: 48, color: Colors.white)
                          .animate(onPlay: (controller) => controller.repeat())
                          .shimmer(duration: 1500.ms),
                  ],
                ),
              ).animate().fadeIn().slideY(begin: -0.2, end: 0),
            ),

            // Sleep timer
            SliverToBoxAdapter(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: AppTheme.radiusMedium,
                  boxShadow: AppTheme.defaultShadow,
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.bedtime,
                                color: AppColors.lavandaPrimary),
                            const SizedBox(width: 8),
                            const Text(
                              'Timer de Sono',
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        if (timerActive)
                          Text(
                            _formatTime(remainingSeconds),
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: AppColors.lavandaPrimary,
                            ),
                          ),
                      ],
                    ),
                    if (!timerActive) ...[
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: Slider(
                              value: sleepMinutes.toDouble(),
                              min: 5,
                              max: 120,
                              divisions: 23,
                              label: '$sleepMinutes min',
                              onChanged: (value) {
                                setState(() {
                                  sleepMinutes = value.toInt();
                                });
                              },
                            ),
                          ),
                          ElevatedButton.icon(
                            onPressed:
                                playingCount > 0 ? _startSleepTimer : null,
                            icon: const Icon(Icons.play_arrow, size: 20),
                            label: const Text('Iniciar'),
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 8),
                            ),
                          ),
                        ],
                      ),
                    ] else ...[
                      const SizedBox(height: 12),
                      ElevatedButton.icon(
                        onPressed: _cancelTimer,
                        icon: const Icon(Icons.cancel),
                        label: const Text('Cancelar Timer'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.coralSecondary,
                        ),
                      ),
                    ],
                  ],
                ),
              ).animate(delay: 100.ms).fadeIn().slideY(begin: 0.1, end: 0),
            ),

            // Sounds grid
            SliverPadding(
              padding: const EdgeInsets.all(16),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.85,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    return _buildSoundCard(index);
                  },
                  childCount: sounds.length,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSoundCard(int index) {
    final sound = sounds[index];

    return GestureDetector(
      onTap: () => _toggleSound(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        decoration: BoxDecoration(
          color: sound.isPlaying ? sound.color.withOpacity(0.2) : Colors.white,
          borderRadius: AppTheme.radiusMedium,
          border: Border.all(
            color: sound.isPlaying ? sound.color : Colors.transparent,
            width: 2,
          ),
          boxShadow: sound.isPlaying
              ? [
                  BoxShadow(
                    color: sound.color.withOpacity(0.4),
                    blurRadius: 12,
                    spreadRadius: 2,
                  )
                ]
              : AppTheme.defaultShadow,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              sound.emoji,
              style: const TextStyle(fontSize: 48),
            )
                .animate(
                  target: sound.isPlaying ? 1 : 0,
                )
                .scale(duration: 300.ms),
            const SizedBox(height: 8),
            Text(
              sound.name,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: sound.isPlaying ? sound.color : Colors.black87,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              sound.description,
              style: TextStyle(
                fontSize: 11,
                color: AppColors.greyMedium,
              ),
              textAlign: TextAlign.center,
            ),
            if (sound.isPlaying) ...[
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Icon(Icons.volume_down,
                            size: 16, color: AppColors.greyMedium),
                        Expanded(
                          child: Slider(
                            value: sound.volume,
                            onChanged: (value) => _updateVolume(index, value),
                            activeColor: sound.color,
                          ),
                        ),
                        const Icon(Icons.volume_up,
                            size: 16, color: AppColors.greyMedium),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    ).animate(delay: (index * 50).ms).fadeIn().scale();
  }
}
