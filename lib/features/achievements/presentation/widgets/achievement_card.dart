import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:serenidadeia/core/theme/theme.dart';
import 'package:serenidadeia/core/constants/constants.dart';
import 'package:serenidadeia/features/achievements/data/models/achievement_model.dart';

class AchievementCard extends StatelessWidget {
  final Achievement achievement;
  final int delayMs;

  const AchievementCard({
    Key? key,
    required this.achievement,
    this.delayMs = 0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isUnlocked = achievement.isUnlocked;

    return Container(
      margin: const EdgeInsets.only(bottom: AppConstants.paddingMedium),
      decoration: BoxDecoration(
        color: isUnlocked ? Colors.white : AppColors.greyLight.withOpacity(0.3),
        borderRadius: AppTheme.radiusMedium,
        border: Border.all(
          color: isUnlocked
              ? achievement.color.withOpacity(0.5)
              : AppColors.greyLight,
          width: 2,
        ),
        boxShadow: isUnlocked
            ? [
                BoxShadow(
                  color: achievement.color.withOpacity(0.2),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ]
            : null,
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        child: Row(
          children: [
            // Icon
            Container(
              padding: const EdgeInsets.all(AppConstants.paddingMedium),
              decoration: BoxDecoration(
                color: isUnlocked
                    ? achievement.color.withOpacity(0.2)
                    : AppColors.greyLight.withOpacity(0.5),
                shape: BoxShape.circle,
              ),
              child: Icon(
                achievement.icon,
                color: isUnlocked ? achievement.color : AppColors.greyMedium,
                size: 32,
              ),
            ),

            const SizedBox(width: AppConstants.paddingMedium),

            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    achievement.title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: isUnlocked
                              ? AppColors.greyDark
                              : AppColors.greyMedium,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    achievement.description,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: isUnlocked
                              ? AppColors.greyMedium
                              : AppColors.greyMedium.withOpacity(0.7),
                        ),
                  ),

                  // Progress bar (only for locked achievements)
                  if (!isUnlocked) ...[
                    const SizedBox(height: AppConstants.paddingSmall),
                    Row(
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(100),
                            child: LinearProgressIndicator(
                              value: achievement.progressPercentage,
                              minHeight: 6,
                              backgroundColor: AppColors.greyLight,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                achievement.color.withOpacity(0.6),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: AppConstants.paddingSmall),
                        Text(
                          '${achievement.currentProgress}/${achievement.targetValue}',
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: AppColors.greyMedium,
                                    fontWeight: FontWeight.w600,
                                  ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),

            // Unlocked badge
            if (isUnlocked)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.paddingSmall,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: achievement.color,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.check,
                  color: Colors.white,
                  size: 16,
                ),
              ).animate(onPlay: (controller) => controller.repeat()).shimmer(
                  duration: 2000.ms, color: Colors.white.withOpacity(0.5)),
          ],
        ),
      ),
    )
        .animate(delay: Duration(milliseconds: delayMs))
        .fadeIn(duration: 400.ms)
        .slideX(begin: -0.2, end: 0, curve: Curves.easeOutCubic);
  }
}
