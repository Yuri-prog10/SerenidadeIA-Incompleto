import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serenidadeia/core/theme/theme.dart';
import 'package:serenidadeia/core/constants/constants.dart';
import 'package:serenidadeia/features/statistics/data/providers/statistics_provider.dart';

class MoodChart extends ConsumerWidget {
  const MoodChart({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(statisticsProvider);
    final moodHistory = stats['moodHistory'] as List;

    return Container(
      padding: const EdgeInsets.all(AppConstants.paddingLarge),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: AppTheme.radiusMedium,
        boxShadow: [
          BoxShadow(
            color: AppColors.lavandaPrimary.withOpacity(0.1),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Chart
          SizedBox(
            height: 120,
            child: CustomPaint(
              painter: _MoodChartPainter(moodHistory),
              child: Container(),
            ),
          ),

          const SizedBox(height: AppConstants.paddingMedium),

          // Legend
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: moodHistory.map((data) {
              return Text(
                data['date'],
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.greyMedium,
                    ),
              );
            }).toList(),
          ),

          const SizedBox(height: AppConstants.paddingMedium),

          // Mood legend
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildMoodLegendItem('😢', 'Muito mal'),
              const SizedBox(width: AppConstants.paddingMedium),
              _buildMoodLegendItem('😐', 'Neutro'),
              const SizedBox(width: AppConstants.paddingMedium),
              _buildMoodLegendItem('😊', 'Ótimo'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMoodLegendItem(String emoji, String label) {
    return Row(
      children: [
        Text(emoji, style: const TextStyle(fontSize: 16)),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            color: AppColors.greyMedium,
          ),
        ),
      ],
    );
  }
}

class _MoodChartPainter extends CustomPainter {
  final List moodHistory;

  _MoodChartPainter(this.moodHistory);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.lavandaPrimary
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          AppColors.lavandaPrimary.withOpacity(0.3),
          AppColors.lavandaPrimary.withOpacity(0.0),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;

    final path = Path();
    final fillPath = Path();

    final spacing = size.width / (moodHistory.length - 1);

    // Start path
    for (int i = 0; i < moodHistory.length; i++) {
      final x = i * spacing;
      final mood = moodHistory[i]['mood'] as int;
      final y = size.height - (mood / 5 * size.height);

      if (i == 0) {
        path.moveTo(x, y);
        fillPath.moveTo(x, size.height);
        fillPath.lineTo(x, y);
      } else {
        path.lineTo(x, y);
        fillPath.lineTo(x, y);
      }

      // Draw points
      final pointPaint = Paint()
        ..color = AppColors.lavandaPrimary
        ..style = PaintingStyle.fill;

      canvas.drawCircle(Offset(x, y), 5, pointPaint);

      // Draw white border
      final borderPaint = Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2;

      canvas.drawCircle(Offset(x, y), 5, borderPaint);
    }

    // Complete fill path
    fillPath.lineTo(size.width, size.height);
    fillPath.close();

    // Draw
    canvas.drawPath(fillPath, fillPaint);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
