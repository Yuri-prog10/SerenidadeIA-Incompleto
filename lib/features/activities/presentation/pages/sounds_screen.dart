import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serenidadeia/features/activities/data/providers/sounds_provider.dart';

class SoundsScreen extends ConsumerWidget {
  const SoundsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final soundsState = ref.watch(soundsProvider);
    final sounds = soundsState.sounds;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: const Icon(Icons.arrow_back, color: Color(0xFF1A1A1A)),
        ),
        title: const Text(
          'Sons da Natureza',
          style: TextStyle(
            color: Color(0xFF1A1A1A),
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
      ),
      body: Column(
        children: [
          // Player de Áudio (Exibido quando tocando)
          if (soundsState.isPlaying)
            _buildMusicPlayer(context, ref, soundsState),
          // Grid de Sons
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: sounds.length,
              itemBuilder: (context, index) {
                final sound = sounds[index];
                final isActive = soundsState.activeSound?.id == sound.id;

                return _SoundCard(
                  sound: sound,
                  isActive: isActive,
                  onTap: () {
                    if (isActive && soundsState.isPlaying) {
                      ref.read(soundsProvider.notifier).stopSound();
                    } else {
                      ref.read(soundsProvider.notifier).playSound(sound);
                    }
                  },
                  delayMs: index * 150,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMusicPlayer(
      BuildContext context, WidgetRef ref, SoundsState soundsState) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: soundsState.activeSound?.color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: soundsState.activeSound?.color ?? Colors.grey,
          width: 2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Tocando',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      soundsState.activeSound?.name ?? '',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1A1A1A),
                      ),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () {
                  ref.read(soundsProvider.notifier).stopSound();
                },
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: soundsState.activeSound?.color,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.pause,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Barra de progresso animada
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: soundsState.progress,
              minHeight: 4,
              backgroundColor: Colors.grey[300],
              valueColor: AlwaysStoppedAnimation<Color>(
                soundsState.activeSound?.color ?? Colors.blue,
              ),
            ),
          )
              .animate(onPlay: (controller) => controller.repeat())
              .shimmer(duration: 1500.ms),
        ],
      ),
    )
        .animate()
        .fadeIn(duration: 400.ms)
        .slideY(begin: -0.2, end: 0, duration: 400.ms);
  }
}

class _SoundCard extends ConsumerWidget {
  final dynamic sound;
  final bool isActive;
  final VoidCallback onTap;
  final int delayMs;

  const _SoundCard({
    Key? key,
    required this.sound,
    required this.isActive,
    required this.onTap,
    required this.delayMs,
  }) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: sound.color.withOpacity(0.15),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isActive ? sound.color : Colors.transparent,
            width: isActive ? 3 : 0,
          ),
          boxShadow: isActive
              ? [
                  BoxShadow(
                    color: sound.color.withOpacity(0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Ícone com pulsação se ativo
            Text(
              sound.icon,
              style: const TextStyle(fontSize: 48),
            )
                .animate(onPlay: (controller) {
                  if (isActive) {
                    controller.repeat();
                  }
                })
                .scale(
                  begin: const Offset(1, 1),
                  end: const Offset(1.15, 1.15),
                  duration: 800.ms,
                )
                .then()
                .scale(
                  begin: const Offset(1.15, 1.15),
                  end: const Offset(1, 1),
                  duration: 800.ms,
                ),
            const SizedBox(height: 12),
            // Nome do som
            Text(
              sound.name,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A1A1A),
              ),
            ),
            const SizedBox(height: 4),
            // Descrição
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                sound.description,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey[600],
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    )
        .animate(delay: Duration(milliseconds: delayMs))
        .fadeIn(duration: 500.ms)
        .slideY(
            begin: 0.3, end: 0, duration: 500.ms, curve: Curves.easeOutCubic);
  }
}
