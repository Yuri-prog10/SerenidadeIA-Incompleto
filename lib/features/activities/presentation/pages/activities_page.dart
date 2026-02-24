/// Aba de Atividades - Ferramentas para ansiedade

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:serenidadeia/core/theme/theme.dart';
import 'package:serenidadeia/core/constants/constants.dart';
import 'package:serenidadeia/features/activities/presentation/widgets/breathing_exercise.dart';
import 'package:serenidadeia/features/activities/presentation/widgets/activity_card.dart';
import 'package:serenidadeia/features/activities/presentation/pages/journal_screen.dart';
import 'package:serenidadeia/features/activities/presentation/pages/sounds_screen.dart';

class ActivitiesPage extends StatelessWidget {
  const ActivitiesPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Título
          Text(
            AppStrings.activitiesTitle,
            style: Theme.of(context).textTheme.headlineLarge,
          )
              .animate()
              .fadeIn(duration: 400.ms)
              .slideX(begin: -0.2, end: 0, duration: 400.ms),
          const SizedBox(height: 8),

          // Subtitle
          Text(
            AppStrings.activitiesSubtitle,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.greyMedium,
                ),
          ).animate().fadeIn(delay: 100.ms, duration: 400.ms),
          const SizedBox(height: AppConstants.paddingXLarge),

          // Breathing Exercise Card
          ActivityCard(
            icon: Icons.air,
            title: AppStrings.breathingExerciseTitle,
            subtitle: AppStrings.breathingExerciseDescription,
            backgroundColor: const Color(0xFFE8F4E6),
            iconBackgroundColor: AppColors.mentaGreen,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const BreathingExercise(),
                ),
              );
            },
            delayMs: 200,
          ),
          const SizedBox(height: AppConstants.paddingMedium),

          // Journaling Card
          ActivityCard(
            icon: Icons.edit_note_rounded,
            title: AppStrings.journalingTitle,
            subtitle: AppStrings.journalingDescription,
            backgroundColor: const Color(0xFFF4F0FD),
            iconBackgroundColor: const Color(0xFFBFA3E5),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const JournalScreen(),
                ),
              );
            },
            delayMs: 300,
          ),
          const SizedBox(height: AppConstants.paddingMedium),

          // Nature Sounds Card
          ActivityCard(
            icon: Icons.music_note_outlined,
            title: AppStrings.soundsOfNatureTitle,
            subtitle: AppStrings.soundsOfNatureDescription,
            backgroundColor: const Color(0xFFE8F4F6),
            iconBackgroundColor: const Color(0xFF9CCCD6),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SoundsScreen(),
                ),
              );
            },
            delayMs: 400,
          )
        ],
      ),
    );
  }
}
