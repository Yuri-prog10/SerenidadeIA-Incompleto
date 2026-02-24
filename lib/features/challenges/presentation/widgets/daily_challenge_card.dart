import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serenidadeia/core/theme/theme.dart';
import 'package:serenidadeia/core/constants/constants.dart';
import 'package:serenidadeia/features/challenges/data/models/challenge_model.dart';
import 'package:serenidadeia/features/challenges/data/providers/challenges_provider.dart';

class DailyChallengeCard extends ConsumerWidget {
  final DailyChallenge challenge;
  final int delayMs;

  const DailyChallengeCard({
    Key? key,
    required this.challenge,
    this.delayMs = 0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GestureDetector(
      onTap: challenge.isCompleted
          ? null
          : () {
              _showCompletionDialog(context, ref);
            },
      child: Container(
        margin: const EdgeInsets.only(bottom: AppConstants.paddingMedium),
        decoration: BoxDecoration(
          color: challenge.isCompleted
              ? challenge.color.withOpacity(0.1)
              : Colors.white,
          borderRadius: AppTheme.radiusMedium,
          border: Border.all(
            color: challenge.isCompleted
                ? challenge.color.withOpacity(0.5)
                : challenge.color.withOpacity(0.3),
            width: 2,
          ),
          boxShadow: challenge.isCompleted
              ? null
              : [
                  BoxShadow(
                    color: challenge.color.withOpacity(0.15),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.paddingMedium),
          child: Row(
            children: [
              // Icon
              Container(
                padding: const EdgeInsets.all(AppConstants.paddingMedium),
                decoration: BoxDecoration(
                  color: challenge.color.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  challenge.isCompleted ? Icons.check_circle : challenge.icon,
                  color: challenge.color,
                  size: 28,
                ),
              ),

              const SizedBox(width: AppConstants.paddingMedium),

              // Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      challenge.title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            decoration: challenge.isCompleted
                                ? TextDecoration.lineThrough
                                : null,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      challenge.description,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.greyMedium,
                          ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: AppConstants.paddingSmall),

              // Points badge
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.paddingSmall,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: challenge.color.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.star,
                      size: 14,
                      color: challenge.color,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '+${challenge.points}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: challenge.color,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    )
        .animate(delay: Duration(milliseconds: delayMs))
        .fadeIn(duration: 400.ms)
        .slideX(begin: -0.2, end: 0, curve: Curves.easeOutCubic);
  }

  void _showCompletionDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: AppTheme.radiusMedium,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              challenge.icon,
              size: 64,
              color: challenge.color,
            ).animate().scale(duration: 400.ms, curve: Curves.elasticOut),
            const SizedBox(height: AppConstants.paddingMedium),
            Text(
              'Completar Desafio?',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: AppConstants.paddingSmall),
            Text(
              challenge.title,
              style: Theme.of(context).textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppConstants.paddingMedium),
            Container(
              padding: const EdgeInsets.all(AppConstants.paddingMedium),
              decoration: BoxDecoration(
                color: challenge.color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.star, color: AppColors.lavandaPrimary),
                  const SizedBox(width: 4),
                  Text(
                    '+${challenge.points} pontos',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: challenge.color,
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              ref
                  .read(dailyChallengesProvider.notifier)
                  .completeChallenge(challenge.id);
              final currentPoints = ref.read(totalPointsProvider);
              ref.read(totalPointsProvider.notifier).state =
                  currentPoints + challenge.points;
              Navigator.pop(context);

              // Show success feedback
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Row(
                    children: [
                      const Icon(Icons.celebration, color: Colors.white),
                      const SizedBox(width: 8),
                      Text('Desafio concluído! +${challenge.points} pontos'),
                    ],
                  ),
                  backgroundColor: challenge.color,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: challenge.color,
            ),
            child: const Text('Completar'),
          ),
        ],
      ),
    );
  }
}
