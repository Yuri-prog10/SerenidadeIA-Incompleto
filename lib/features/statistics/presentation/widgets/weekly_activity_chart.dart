import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serenidadeia/core/theme/theme.dart';
import 'package:serenidadeia/core/constants/constants.dart';
import 'package:serenidadeia/features/statistics/data/providers/statistics_provider.dart';

class WeeklyActivityChart extends ConsumerWidget {
  const WeeklyActivityChart({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(statisticsProvider);
    final weeklyActivity = stats['weeklyActivity'] as List<int>;

    final days = ['Seg', 'Ter', 'Qua', 'Qui', 'Sex', 'Sáb', 'Dom'];

    return Container(
      padding: const EdgeInsets.all(AppConstants.paddingLarge),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: AppTheme.radiusMedium,
        boxShadow: [
          BoxShadow(
            color: AppColors.mentaGreen.withOpacity(0.1),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Chart
          SizedBox(
            height: 140,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(7, (index) {
                return _buildBar(
                  context,
                  weeklyActivity[index],
                  days[index],
                  index == 6, // Highlight today
                );
              }),
            ),
          ),

          const SizedBox(height: AppConstants.paddingMedium),

          // Description
          Text(
            'Atividades incluem: humores, respiração, meditação e diário',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.greyMedium,
                ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildBar(BuildContext context, int value, String day, bool isToday) {
    final maxValue = 10; // Max activities per day
    final height = (value / maxValue * 100).clamp(20.0, 100.0);

    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        // Value
        Text(
          value.toString(),
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: isToday ? AppColors.mentaGreen : AppColors.greyMedium,
              ),
        ),
        const SizedBox(height: 4),

        // Bar
        Container(
          width: 32,
          height: height,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: isToday
                  ? [AppColors.mentaGreen, AppColors.mentaGreenDark]
                  : [
                      AppColors.mentaGreen.withOpacity(0.6),
                      AppColors.mentaGreen.withOpacity(0.3),
                    ],
            ),
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(8),
            ),
          ),
        ),

        const SizedBox(height: 4),

        // Day label
        Text(
          day,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: isToday ? AppColors.mentaGreen : AppColors.greyMedium,
                fontWeight: isToday ? FontWeight.bold : FontWeight.normal,
              ),
        ),
      ],
    );
  }
}
