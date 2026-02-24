/// BREATHING EXERCISE - Respiração Guiada 4-7-8
/// - Círculo animado que cresce e diminui (técnica 4-7-8)
/// - 4 segundos: Inalar (círculo cresce)
/// - 7 segundos: Segurar (círculo mantém)
/// - 8 segundos: Expirar (círculo diminui)
/// - Contador de ciclos
/// - Instruções visuais

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serenidadeia/core/constants/constants.dart';
import 'package:serenidadeia/core/theme/theme.dart';

// Provider para controlar o estado da respiração
final breathingStateProvider = StateProvider<BreathingState>((ref) {
  return BreathingState.inhale;
});

final breathingCycleCountProvider = StateProvider<int>((ref) => 0);
final isBreathingActiveProvider = StateProvider<bool>((ref) => false);

enum BreathingState {
  inhale, // Inalar - 4 segundos
  hold, // Segurar - 7 segundos
  exhale, // Expirar - 8 segundos
}

class BreathingExercise extends ConsumerStatefulWidget {
  const BreathingExercise({Key? key}) : super(key: key);

  @override
  ConsumerState<BreathingExercise> createState() => _BreathingExerciseState();
}

class _BreathingExerciseState extends ConsumerState<BreathingExercise> {
  @override
  void dispose() {
    super.dispose();
  }

  void _startBreathing() {
    ref.read(isBreathingActiveProvider.notifier).state = true;
    ref.read(breathingCycleCountProvider.notifier).state = 0;
    _runBreathingCycle();
  }

  void _stopBreathing() {
    ref.read(isBreathingActiveProvider.notifier).state = false;
    ref.read(breathingStateProvider.notifier).state = BreathingState.inhale;
  }

  Future<void> _runBreathingCycle() async {
    final isActive = ref.read(isBreathingActiveProvider);
    if (!isActive) return;

    // INALAR - 4 segundos
    ref.read(breathingStateProvider.notifier).state = BreathingState.inhale;
    await Future.delayed(const Duration(seconds: 4));

    if (!ref.read(isBreathingActiveProvider)) return;

    // SEGURAR - 7 segundos
    ref.read(breathingStateProvider.notifier).state = BreathingState.hold;
    await Future.delayed(const Duration(seconds: 7));

    if (!ref.read(isBreathingActiveProvider)) return;

    // EXPIRAR - 8 segundos
    ref.read(breathingStateProvider.notifier).state = BreathingState.exhale;
    await Future.delayed(const Duration(seconds: 8));

    if (!ref.read(isBreathingActiveProvider)) return;

    // Incrementa contador e reinicia ciclo
    ref.read(breathingCycleCountProvider.notifier).state++;
    _runBreathingCycle();
  }

  @override
  Widget build(BuildContext context) {
    final breathingState = ref.watch(breathingStateProvider);
    final cycleCount = ref.watch(breathingCycleCountProvider);
    final isActive = ref.watch(isBreathingActiveProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Respiração Guiada 4-7-8'),
        backgroundColor: AppColors.lavandaLight.withOpacity(0.3),
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.lavandaLight.withOpacity(0.3),
              AppColors.bluSereneLight.withOpacity(0.2),
              AppColors.whitePure,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // ===== HEADER COM INSTRUÇÕES =====
              Padding(
                padding: const EdgeInsets.all(AppConstants.paddingLarge),
                child: Column(
                  children: [
                    Text(
                      'Técnica 4-7-8',
                      style:
                          Theme.of(context).textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: AppColors.greyDark,
                              ),
                    ),
                    const SizedBox(height: AppConstants.paddingSmall),
                    Text(
                      'Inale por 4s • Segure por 7s • Expire por 8s',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.greyMedium,
                          ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),

              // ===== CÍRCULO ANIMADO =====
              Expanded(
                child: Center(
                  child: _buildAnimatedCircle(breathingState, isActive),
                ),
              ),

              // ===== CONTADOR DE CICLOS =====
              Container(
                padding: const EdgeInsets.all(AppConstants.paddingMedium),
                child: Column(
                  children: [
                    Text(
                      'Ciclos completados',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.greyMedium,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '$cycleCount',
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: AppColors.lavandaPrimary,
                          ),
                    ),
                  ],
                ),
              ),

              // ===== BOTÕES DE CONTROLE =====
              Padding(
                padding: const EdgeInsets.all(AppConstants.paddingLarge),
                child: Row(
                  children: [
                    if (!isActive) ...[
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _startBreathing,
                          icon: const Icon(Icons.play_arrow),
                          label: const Text('Iniciar'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.mentaGreen,
                            foregroundColor: AppColors.whitePure,
                            padding: const EdgeInsets.symmetric(
                              vertical: AppConstants.paddingMedium,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: AppTheme.radiusMedium,
                            ),
                          ),
                        ),
                      ),
                    ] else ...[
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _stopBreathing,
                          icon: const Icon(Icons.stop),
                          label: const Text('Parar'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.errorSoft,
                            foregroundColor: AppColors.whitePure,
                            padding: const EdgeInsets.symmetric(
                              vertical: AppConstants.paddingMedium,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: AppTheme.radiusMedium,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              // ===== DICAS =====
              Container(
                margin: const EdgeInsets.all(AppConstants.paddingLarge),
                padding: const EdgeInsets.all(AppConstants.paddingMedium),
                decoration: BoxDecoration(
                  color: AppColors.bluSereneLight.withOpacity(0.3),
                  borderRadius: AppTheme.radiusMedium,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.lightbulb_outline,
                          size: 20,
                          color: AppColors.bluSerenePrimary,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Dicas',
                          style:
                              Theme.of(context).textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.greyDark,
                                  ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '• Encontre um lugar tranquilo\n'
                      '• Sente-se confortavelmente\n'
                      '• Respire pelo nariz, expire pela boca\n'
                      '• Faça 3-4 ciclos para relaxamento',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.greyMedium,
                            height: 1.5,
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAnimatedCircle(BreathingState state, bool isActive) {
    // Tamanhos do círculo baseado no estado
    final double circleSize;
    final Duration animationDuration;
    final String instruction;
    final Color circleColor;

    switch (state) {
      case BreathingState.inhale:
        circleSize = 200; // Cresce
        animationDuration = const Duration(seconds: 4);
        instruction = 'Inale';
        circleColor = AppColors.mentaGreen;
        break;
      case BreathingState.hold:
        circleSize = 200; // Mantém
        animationDuration = const Duration(seconds: 7);
        instruction = 'Segure';
        circleColor = AppColors.bluSerenePrimary;
        break;
      case BreathingState.exhale:
        circleSize = 100; // Diminui
        animationDuration = const Duration(seconds: 8);
        instruction = 'Expire';
        circleColor = AppColors.lavandaPrimary;
        break;
    }

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Instrução
        Text(
          instruction,
          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: circleColor,
              ),
        )
            .animate(
              onPlay: (controller) => controller.repeat(),
            )
            .fadeIn(duration: 500.ms)
            .then()
            .fadeOut(duration: 500.ms),

        const SizedBox(height: AppConstants.paddingXLarge),

        // Círculo animado
        AnimatedContainer(
          duration:
              isActive ? animationDuration : const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          width: isActive
              ? circleSize
              : 100, // Tamanho inicial quando não está ativo
          height: isActive ? circleSize : 100,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [
                circleColor.withOpacity(0.3),
                circleColor.withOpacity(0.6),
                circleColor.withOpacity(0.9),
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: circleColor.withOpacity(0.4),
                blurRadius: 30,
                spreadRadius: 10,
              ),
            ],
          ),
          child: Center(
            child: Container(
              width: (isActive ? circleSize : 100) * 0.5,
              height: (isActive ? circleSize : 100) * 0.5,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: circleColor.withOpacity(0.8),
              ),
            ),
          ),
        )
            .animate(
              onPlay: (controller) => isActive ? controller.repeat() : null,
            )
            .scale(
              begin: const Offset(1, 1),
              end: const Offset(1.05, 1.05),
              duration: 1000.ms,
              curve: Curves.easeInOut,
            )
            .then()
            .scale(
              begin: const Offset(1.05, 1.05),
              end: const Offset(1, 1),
              duration: 1000.ms,
              curve: Curves.easeInOut,
            ),

        const SizedBox(height: AppConstants.paddingXLarge),

        // Timer visual
        if (isActive)
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.paddingLarge,
              vertical: AppConstants.paddingSmall,
            ),
            decoration: BoxDecoration(
              color: circleColor.withOpacity(0.1),
              borderRadius: AppTheme.radiusMedium,
            ),
            child: Text(
              _getTimerText(state),
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: circleColor,
                  ),
            ),
          )
              .animate(
                onPlay: (controller) => controller.repeat(),
              )
              .fadeIn(duration: 500.ms)
              .then()
              .fadeOut(duration: 500.ms),
      ],
    );
  }

  String _getTimerText(BreathingState state) {
    switch (state) {
      case BreathingState.inhale:
        return '4 segundos';
      case BreathingState.hold:
        return '7 segundos';
      case BreathingState.exhale:
        return '8 segundos';
    }
  }
}
