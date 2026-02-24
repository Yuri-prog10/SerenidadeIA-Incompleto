import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serenidadeia/core/theme/theme.dart';
import 'package:serenidadeia/core/constants/constants.dart';
import 'package:serenidadeia/core/extensions/extensions.dart';
import 'package:serenidadeia/shared/providers/app_providers.dart';
import 'package:serenidadeia/shared/widgets/sos_button.dart';
import 'package:serenidadeia/features/home/presentation/widgets/mood_tracker.dart';
import 'package:serenidadeia/features/home/presentation/widgets/daily_phrase_card.dart';
import 'package:serenidadeia/features/challenges/data/providers/challenges_provider.dart';
import 'package:serenidadeia/features/challenges/presentation/widgets/daily_challenge_card.dart';
import 'package:serenidadeia/features/achievements/data/providers/achievements_provider.dart';
import 'package:serenidadeia/features/achievements/presentation/pages/achievements_page.dart';
import 'package:serenidadeia/features/statistics/presentation/pages/statistics_page.dart';
import 'package:serenidadeia/features/statistics/data/providers/statistics_provider.dart';
import 'package:serenidadeia/features/meditation/presentation/pages/meditations_list_page.dart';
import 'package:serenidadeia/features/games/presentation/pages/games_hub_page.dart';
import 'package:serenidadeia/features/sounds/presentation/pages/sound_library_page.dart';

class HomePage extends ConsumerWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userName = ref.watch(userNameProvider);
    final greeting = DateTime.now().getGreeting();
    final challenges = ref.watch(dailyChallengesProvider);
    final achievementStats = ref.watch(achievementsStatsProvider);
    final stats = ref.watch(statisticsProvider);

    return Scaffold(
      body: Stack(
        children: [
          // Main content
          SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.paddingMedium,
                  vertical: AppConstants.paddingLarge,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // GREETING
                    _buildGreetingSection(context, greeting, userName, stats)
                        .animate()
                        .fadeIn(duration: 400.ms)
                        .slideY(begin: -0.2, end: 0),

                    const SizedBox(height: AppConstants.paddingLarge),

                    // QUICK ACCESS CARDS
                    Text(
                      '⚡ Acesso Rápido',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ).animate(delay: 200.ms).fadeIn(),

                    const SizedBox(height: AppConstants.paddingMedium),

                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _buildQuickAccessCard(
                            context,
                            icon: Icons.emoji_events,
                            title: 'Conquistas',
                            subtitle:
                                '${achievementStats['unlocked']}/${achievementStats['total']}',
                            color: AppColors.lavandaPrimary,
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const AchievementsPage()),
                            ),
                            delayMs: 250,
                          ),
                          _buildQuickAccessCard(
                            context,
                            icon: Icons.bar_chart,
                            title: 'Estatísticas',
                            subtitle: '${stats['currentStreak']} dias',
                            color: AppColors.mentaGreen,
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const StatisticsPage()),
                            ),
                            delayMs: 300,
                          ),
                          _buildQuickAccessCard(
                            context,
                            icon: Icons.spa,
                            title: 'Meditações',
                            subtitle: '6 disponíveis',
                            color: AppColors.bluSerene,
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const MeditationsListPage()),
                            ),
                            delayMs: 350,
                          ),
                          _buildQuickAccessCard(
                            context,
                            icon: Icons.videogame_asset,
                            title: 'Jogos',
                            subtitle: '6 jogos',
                            color: AppColors.peachSecondary,
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const GamesHubPage()),
                            ),
                            delayMs: 400,
                          ),
                          _buildQuickAccessCard(
                            context,
                            icon: Icons.music_note,
                            title: 'Sons',
                            subtitle: '10 ambientes',
                            color: const Color(0xFF89CFF0),
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const SoundLibraryPage()),
                            ),
                            delayMs: 450,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: AppConstants.paddingLarge),

                    // DAILY CHALLENGES
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '🎯 Desafios de Hoje',
                          style:
                              Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppConstants.paddingMedium,
                            vertical: AppConstants.paddingSmall,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.lavandaPrimary.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.star,
                                size: 16,
                                color: AppColors.lavandaPrimary,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '${ref.watch(dailyChallengesProvider.notifier).todayPoints} pts',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.lavandaPrimary,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ).animate(delay: 400.ms).fadeIn(),

                    const SizedBox(height: AppConstants.paddingMedium),

                    ...List.generate(challenges.length, (index) {
                      return DailyChallengeCard(
                        challenge: challenges[index],
                        delayMs: 450 + (index * 50),
                      );
                    }),

                    const SizedBox(height: AppConstants.paddingLarge),

                    // MOOD TRACKER
                    Text(
                      '😊 Como você está?',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ).animate(delay: 600.ms).fadeIn(),

                    const SizedBox(height: AppConstants.paddingMedium),

                    const MoodTracker(),

                    const SizedBox(height: AppConstants.paddingLarge),

                    // DAILY PHRASE
                    Text(
                      '✨ Frase do Dia',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ).animate(delay: 700.ms).fadeIn(),

                    const SizedBox(height: AppConstants.paddingMedium),

                    const DailyPhraseCard(),

                    const SizedBox(height: 100), // Space for FAB
                  ],
                ),
              ),
            ),
          ),

          // SOS BUTTON (Floating)
          Positioned(
            right: 16,
            bottom: 16,
            child: const SOSButton()
                .animate(delay: 800.ms)
                .scale(begin: const Offset(0, 0), curve: Curves.elasticOut),
          ),
        ],
      ),
    );
  }

  Widget _buildGreetingSection(
    BuildContext context,
    String greeting,
    String userName,
    Map<String, dynamic> stats,
  ) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.paddingLarge),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.lavandaPrimary.withOpacity(0.2),
            AppColors.mentaGreen.withOpacity(0.2),
          ],
        ),
        borderRadius: AppTheme.radiusLarge,
        boxShadow: AppTheme.defaultShadow,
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
                      '$greeting, $userName! 👋',
                      style:
                          Theme.of(context).textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Como está seu dia hoje?',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.greyMedium,
                          ),
                    ),
                  ],
                ),
              ),
              // Streak badge
              Container(
                padding: const EdgeInsets.all(AppConstants.paddingMedium),
                decoration: BoxDecoration(
                  color: const Color(0xFFFF6B6B).withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.local_fire_department,
                      color: Color(0xFFFF6B6B),
                      size: 28,
                    ),
                    Text(
                      '${stats['currentStreak']}',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFFFF6B6B),
                          ),
                    ),
                  ],
                ),
              ).animate(onPlay: (controller) => controller.repeat()).shimmer(
                  duration: 2000.ms,
                  color: const Color(0xFFFF6B6B).withOpacity(0.3)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickAccessCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
    required int delayMs,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 140,
        margin: const EdgeInsets.only(right: AppConstants.paddingMedium),
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: AppTheme.radiusMedium,
          border: Border.all(color: color.withOpacity(0.3), width: 2),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.15),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(AppConstants.paddingSmall),
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(height: AppConstants.paddingSmall),
            Text(
              title,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            Text(
              subtitle,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.greyMedium,
                  ),
            ),
          ],
        ),
      ),
    )
        .animate(delay: Duration(milliseconds: delayMs))
        .fadeIn(duration: 400.ms)
        .scale(begin: const Offset(0.8, 0.8), curve: Curves.easeOutBack);
  }
}
