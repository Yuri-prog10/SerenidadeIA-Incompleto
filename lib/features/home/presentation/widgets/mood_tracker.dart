/// - Visual: 5 botões com emojis grandes
/// - Animação: Scale + cor ao selecionar
/// - Feedback: Som e animação visual
/// - Storage: Salva em Riverpod provider

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serenidadeia/core/theme/theme.dart';
import 'package:serenidadeia/core/constants/constants.dart';
import 'package:serenidadeia/shared/providers/app_providers.dart';

class MoodTracker extends ConsumerWidget {
  const MoodTracker({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedMood = ref.watch(currentMoodProvider);

    return Card(
      shape: RoundedRectangleBorder(borderRadius: AppTheme.radiusMedium),
      child: Container(
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        decoration: BoxDecoration(
          borderRadius: AppTheme.radiusMedium,
          color: AppColors.whitePure,
          boxShadow: AppTheme.defaultShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ===== TÍTULO =====
            Text(
              AppStrings.homeMoodTrackerTitle,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: AppColors.greyDark,
                  ),
            ),
            const SizedBox(height: 4),

            // ===== SUBTÍTULO =====
            Text(
              AppStrings.homeMoodTrackerSubtitle,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.greyMedium,
                  ),
            ),
            const SizedBox(height: AppConstants.paddingMedium),

            // ===== MOOD SELECTOR (5 EMOJIS) =====
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _MoodButton(
                  emoji: '😢',
                  label: 'Muito Mal',
                  moodKey: 'very_bad',
                  isSelected: selectedMood == 'very_bad',
                  onPressed: () {
                    ref.read(currentMoodProvider.notifier).state = 'very_bad';
                  },
                ),
                _MoodButton(
                  emoji: '😟',
                  label: 'Mal',
                  moodKey: 'bad',
                  isSelected: selectedMood == 'bad',
                  onPressed: () {
                    ref.read(currentMoodProvider.notifier).state = 'bad';
                  },
                ),
                _MoodButton(
                  emoji: '😐',
                  label: 'Neutro',
                  moodKey: 'neutral',
                  isSelected: selectedMood == 'neutral',
                  onPressed: () {
                    ref.read(currentMoodProvider.notifier).state = 'neutral';
                  },
                ),
                _MoodButton(
                  emoji: '🙂',
                  label: 'Bem',
                  moodKey: 'good',
                  isSelected: selectedMood == 'good',
                  onPressed: () {
                    ref.read(currentMoodProvider.notifier).state = 'good';
                  },
                ),
                _MoodButton(
                  emoji: '😊',
                  label: 'Muito Bem',
                  moodKey: 'very_good',
                  isSelected: selectedMood == 'very_good',
                  onPressed: () {
                    ref.read(currentMoodProvider.notifier).state = 'very_good';
                  },
                ),
              ],
            ),

            // ===== FEEDBACK TEXT (Apareça quando selecionado) =====
            if (selectedMood != null)
              Padding(
                padding: const EdgeInsets.only(top: AppConstants.paddingMedium),
                child: Center(
                  child: Text(
                    _getMoodText(selectedMood),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.mentaGreen,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ),
              ).animate().fadeIn(duration: const Duration(milliseconds: 300)),
          ],
        ),
      ),
    );
  }

  /// Retorna o texto de feedback baseado no mood selecionado
  String _getMoodText(String mood) {
    switch (mood) {
      case 'very_bad':
        return 'Que tal fazer uma respiração guiada? 🧘';
      case 'bad':
        return 'Tente uma atividade relaxante';
      case 'neutral':
        return 'Dia tranquilo, continue assim';
      case 'good':
        return 'Ótimo! Você está no caminho certo';
      case 'very_good':
        return 'Maravilhoso! Continue assim! ✨';
      default:
        return '';
    }
  }
}

/// Botão individual de mood com animação
class _MoodButton extends StatefulWidget {
  final String emoji;
  final String label;
  final String moodKey;
  final bool isSelected;
  final VoidCallback onPressed;

  const _MoodButton({
    required this.emoji,
    required this.label,
    required this.moodKey,
    required this.isSelected,
    required this.onPressed,
  });

  @override
  State<_MoodButton> createState() => _MoodButtonState();
}

class _MoodButtonState extends State<_MoodButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) {
        setState(() => _isPressed = false);
        widget.onPressed();
      },
      onTapCancel: () => setState(() => _isPressed = false),
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color:
              widget.isSelected ? AppColors.lavandaLight : Colors.transparent,
          border: Border.all(
            color: widget.isSelected
                ? AppColors.lavandaPrimary
                : AppColors.greyLight,
            width: widget.isSelected ? 2 : 1,
          ),
        ),
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // ===== EMOJI (com animação de scale) =====
            Text(
              widget.emoji,
              style: const TextStyle(fontSize: 32),
            )
                .animate(
                  onPlay: (controller) {},
                )
                .scale(
                  begin: Offset(widget.isSelected ? 0.9 : 1.0,
                      widget.isSelected ? 0.9 : 1.0),
                  end: Offset(widget.isSelected ? 1.2 : 1.0,
                      widget.isSelected ? 1.2 : 1.0),
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.elasticOut,
                ),
          ],
        ),
      ),
    );
  }
}
