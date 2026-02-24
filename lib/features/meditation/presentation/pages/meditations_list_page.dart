/// Lista de meditações guiadas disponíveis

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serenidadeia/core/theme/theme.dart';
import 'package:serenidadeia/core/constants/constants.dart';
import 'package:serenidadeia/features/meditation/data/providers/meditation_provider.dart';
import 'package:serenidadeia/features/meditation/presentation/widgets/meditation_card.dart';
import 'package:serenidadeia/features/meditation/presentation/pages/meditation_player_page.dart';

class MeditationsListPage extends ConsumerWidget {
  const MeditationsListPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final meditations = ref.watch(meditationsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('🧘 Meditações Guiadas'),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(AppConstants.paddingLarge),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.lavandaPrimary.withOpacity(0.2),
                    AppColors.bluSerene.withOpacity(0.2),
                  ],
                ),
                borderRadius: AppTheme.radiusMedium,
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.spa,
                    size: 40,
                    color: AppColors.lavandaPrimary,
                  ),
                  const SizedBox(width: AppConstants.paddingMedium),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Encontre sua paz interior',
                          style:
                              Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                        ),
                        Text(
                          'Escolha uma meditação guiada',
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: AppColors.greyMedium,
                                  ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(duration: 400.ms).slideY(begin: -0.2, end: 0),

            const SizedBox(height: AppConstants.paddingLarge),

            // Meditations list
            Text(
              'Todas as Meditações',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ).animate(delay: 200.ms).fadeIn(),

            const SizedBox(height: AppConstants.paddingMedium),

            ...List.generate(meditations.length, (index) {
              final meditation = meditations[index];
              return MeditationCard(
                meditation: meditation,
                delayMs: 250 + (index * 50),
                onTap: () {
                  ref.read(currentMeditationProvider.notifier).state =
                      meditation;
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const MeditationPlayerPage(),
                    ),
                  );
                },
              );
            }),
          ],
        ),
      ),
    );
  }
}
