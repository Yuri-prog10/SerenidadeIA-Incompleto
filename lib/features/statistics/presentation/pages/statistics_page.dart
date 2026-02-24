import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serenidadeia/core/theme/theme.dart';
import 'package:serenidadeia/core/constants/constants.dart';
import 'package:serenidadeia/features/statistics/data/providers/statistics_provider.dart';
import 'package:serenidadeia/features/statistics/presentation/widgets/mood_chart.dart';
import 'package:serenidadeia/features/statistics/presentation/widgets/stat_card.dart';
import 'package:serenidadeia/features/statistics/presentation/widgets/weekly_activity_chart.dart';

class StatisticsPage extends ConsumerWidget {
  const StatisticsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(statisticsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('📊 Estatísticas'),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header com streak
            _buildStreakCard(context, stats['currentStreak'])
                .animate()
                .fadeIn(duration: 400.ms)
                .slideY(begin: -0.2, end: 0),

            const SizedBox(height: AppConstants.paddingLarge),

            // Stats grid
            Text(
              '📈 Visão Geral',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ).animate(delay: 200.ms).fadeIn(),

            const SizedBox(height: AppConstants.paddingMedium),

            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: AppConstants.paddingMedium,
              mainAxisSpacing: AppConstants.paddingMedium,
              childAspectRatio: 1.4,
              children: [
                StatCard(
                  icon: Icons.emoji_emotions,
                  title: 'Humores',
                  value: stats['totalMoods'].toString(),
                  subtitle: 'registrados',
                  color: AppColors.lavandaPrimary,
                  delayMs: 250,
                ),
                StatCard(
                  icon: Icons.air,
                  title: 'Respiração',
                  value: stats['totalBreathing'].toString(),
                  subtitle: 'exercícios',
                  color: AppColors.mentaGreen,
                  delayMs: 300,
                ),
                StatCard(
                  icon: Icons.spa,
                  title: 'Meditação',
                  value: '${stats['totalMeditationMinutes']}min',
                  subtitle: 'meditados',
                  color: AppColors.bluSerene,
                  delayMs: 350,
                ),
                StatCard(
                  icon: Icons.menu_book,
                  title: 'Diário',
                  value: stats['totalJournalEntries'].toString(),
                  subtitle: 'entradas',
                  color: const Color(0xFFFFB6C1),
                  delayMs: 400,
                ),
              ],
            ),

            const SizedBox(height: AppConstants.paddingLarge),

            // Mood chart
            Text(
              '😊 Histórico de Humor',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ).animate(delay: 450.ms).fadeIn(),

            const SizedBox(height: AppConstants.paddingMedium),

            const MoodChart()
                .animate(delay: 500.ms)
                .fadeIn()
                .slideY(begin: 0.1, end: 0),

            const SizedBox(height: AppConstants.paddingLarge),

            // Weekly activity
            Text(
              '📅 Atividade Semanal',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ).animate(delay: 550.ms).fadeIn(),

            const SizedBox(height: AppConstants.paddingMedium),

            const WeeklyActivityChart()
                .animate(delay: 600.ms)
                .fadeIn()
                .slideY(begin: 0.1, end: 0),

            const SizedBox(height: AppConstants.paddingLarge),

            // Insights section
            _buildInsightsSection(context, stats)
                .animate(delay: 650.ms)
                .fadeIn()
                .slideY(begin: 0.1, end: 0),
          ],
        ),
      ),
    );
  }

  Widget _buildStreakCard(BuildContext context, int streak) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.paddingLarge),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFF6B6B), Color(0xFFFF8C42)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: AppTheme.radiusLarge,
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFF6B6B).withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(AppConstants.paddingMedium),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.local_fire_department,
              color: Colors.white,
              size: 40,
            ),
          )
              .animate(onPlay: (controller) => controller.repeat())
              .scale(
                  duration: 1000.ms,
                  begin: const Offset(1, 1),
                  end: const Offset(1.1, 1.1))
              .then()
              .scale(
                  duration: 1000.ms,
                  begin: const Offset(1.1, 1.1),
                  end: const Offset(1, 1)),
          const SizedBox(width: AppConstants.paddingMedium),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$streak dias',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                Text(
                  'Sequência atual',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Colors.white.withOpacity(0.9),
                      ),
                ),
              ],
            ),
          ),
          if (streak >= 3)
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.paddingMedium,
                vertical: AppConstants.paddingSmall,
              ),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '🔥 Em chamas!',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildInsightsSection(
      BuildContext context, Map<String, dynamic> stats) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.paddingLarge),
      decoration: BoxDecoration(
        color: AppColors.lavandaExtraLight,
        borderRadius: AppTheme.radiusMedium,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.lightbulb, color: AppColors.lavandaPrimary),
              const SizedBox(width: AppConstants.paddingSmall),
              Text(
                'Insights',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.lavandaPrimary,
                    ),
              ),
            ],
          ),
          const SizedBox(height: AppConstants.paddingMedium),
          _buildInsightItem(
            context,
            '✨ Você está ${stats['moodTrend'] == 'up' ? 'melhorando' : 'estável'}!',
            'Seu humor tem se mantido positivo nos últimos dias.',
          ),
          const Divider(height: AppConstants.paddingMedium),
          _buildInsightItem(
            context,
            '🎯 Continue assim!',
            'Você completou ${stats['totalBreathing']} exercícios de respiração.',
          ),
          const Divider(height: AppConstants.paddingMedium),
          _buildInsightItem(
            context,
            '💪 Consistência é tudo',
            'Sua sequência de ${stats['currentStreak']} dias mostra dedicação.',
          ),
        ],
      ),
    );
  }

  Widget _buildInsightItem(
      BuildContext context, String title, String description) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          description,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.greyMedium,
              ),
        ),
      ],
    );
  }
}
