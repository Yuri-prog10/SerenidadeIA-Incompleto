import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Modelo para representar um som da natureza
class NatureSound {
  final String id;
  final String name;
  final String icon; // Usando emoji ou tipo de ícone
  final String description;
  final Color color;

  NatureSound({
    required this.id,
    required this.name,
    required this.icon,
    required this.description,
    required this.color,
  });
}

/// Notifier para gerenciar o estado do player de áudio
class SoundsNotifier extends StateNotifier<SoundsState> {
  SoundsNotifier()
      : super(SoundsState(
          sounds: [
            NatureSound(
              id: '1',
              name: 'Chuva',
              icon: '🌧️',
              description: 'Som relaxante de chuva',
              color: const Color(0xFF9CCCD6),
            ),
            NatureSound(
              id: '2',
              name: 'Floresta',
              icon: '🌲',
              description: 'Pássaros e folhas ao vento',
              color: const Color(0xFF9DCB7A),
            ),
            NatureSound(
              id: '3',
              name: 'Oceano',
              icon: '🌊',
              description: 'Ondas batendo na praia',
              color: const Color(0xFF6BA5CE),
            ),
            NatureSound(
              id: '4',
              name: 'Fogueira',
              icon: '🔥',
              description: 'Crepitação aconchegante',
              color: const Color(0xFFFFA500),
            ),
          ],
          activeSound: null,
          isPlaying: false,
          progress: 0.0,
        ));

  /// Seleciona um som e inicia a reprodução
  void playSound(NatureSound sound) {
    state = state.copyWith(
      activeSound: sound,
      isPlaying: true,
      progress: 0.0,
    );
    _simulatePlayback();
  }

  /// Para a reprodução do som
  void stopSound() {
    state = state.copyWith(
      isPlaying: false,
      progress: 0.0,
    );
  }

  /// Simula o progresso da música (de 0 a 1)
  void _simulatePlayback() {
    // Simula uma música de 30 segundos
    Future.delayed(const Duration(milliseconds: 100), () {
      if (state.isPlaying && state.progress < 1.0) {
        final newProgress = state.progress + 0.01;
        state = state.copyWith(progress: newProgress);
        if (newProgress < 1.0) {
          _simulatePlayback();
        } else {
          // Resetar ao terminar
          stopSound();
        }
      }
    });
  }
}

/// Estado do player de áudio
class SoundsState {
  final List<NatureSound> sounds;
  final NatureSound? activeSound;
  final bool isPlaying;
  final double progress;

  SoundsState({
    required this.sounds,
    required this.activeSound,
    required this.isPlaying,
    required this.progress,
  });

  SoundsState copyWith({
    List<NatureSound>? sounds,
    NatureSound? activeSound,
    bool? isPlaying,
    double? progress,
  }) {
    return SoundsState(
      sounds: sounds ?? this.sounds,
      activeSound: activeSound ?? this.activeSound,
      isPlaying: isPlaying ?? this.isPlaying,
      progress: progress ?? this.progress,
    );
  }
}

final soundsProvider = StateNotifierProvider<SoundsNotifier, SoundsState>(
  (ref) => SoundsNotifier(),
);

final activeSoundProvider = Provider<NatureSound?>((ref) {
  return ref.watch(soundsProvider).activeSound;
});

final isPlayingProvider = Provider<bool>((ref) {
  return ref.watch(soundsProvider).isPlaying;
});
