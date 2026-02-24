/// GRATITUDE GARDEN GAME
/// Jogo terapêutico: Cultive um jardim virtual escrevendo gratidões
/// Cada gratidão planta uma nova flor ou elemento no seu jardim

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serenidadeia/core/theme/theme.dart';
import 'package:serenidadeia/core/constants/constants.dart';

// Garden State Provider
final gardenProvider =
    StateNotifierProvider<GardenNotifier, GardenState>((ref) {
  return GardenNotifier();
});

class GardenState {
  final List<GardenItem> items;
  final int gratitudeCount;
  final int level;

  GardenState({
    required this.items,
    required this.gratitudeCount,
    required this.level,
  });

  GardenState copyWith({
    List<GardenItem>? items,
    int? gratitudeCount,
    int? level,
  }) {
    return GardenState(
      items: items ?? this.items,
      gratitudeCount: gratitudeCount ?? this.gratitudeCount,
      level: level ?? this.level,
    );
  }
}

class GardenNotifier extends StateNotifier<GardenState> {
  GardenNotifier()
      : super(GardenState(
          items: [],
          gratitudeCount: 0,
          level: 1,
        ));

  void addGratitude(String text) {
    final newItem = _createGardenItem(text);

    state = state.copyWith(
      items: [...state.items, newItem],
      gratitudeCount: state.gratitudeCount + 1,
      level: ((state.gratitudeCount + 1) / 5).floor() + 1,
    );
  }

  GardenItem _createGardenItem(String gratitude) {
    final types = [
      GardenItemType.flower,
      GardenItemType.tree,
      GardenItemType.butterfly,
      GardenItemType.bird,
      GardenItemType.sun,
      GardenItemType.rainbow,
    ];

    // Type based on level
    GardenItemType type;
    if (state.level >= 5) {
      type = types[5]; // rainbow
    } else if (state.level >= 4) {
      type = types[4]; // sun
    } else if (state.level >= 3) {
      type = types[3]; // bird
    } else if (state.level >= 2) {
      type = types[2]; // butterfly
    } else {
      type = types[state.items.length % 2]; // alternate flower/tree
    }

    return GardenItem(
      id: DateTime.now().millisecondsSinceEpoch,
      type: type,
      gratitudeText: gratitude,
      createdAt: DateTime.now(),
    );
  }

  void clearGarden() {
    state = GardenState(items: [], gratitudeCount: 0, level: 1);
  }
}

enum GardenItemType {
  flower,
  tree,
  butterfly,
  bird,
  sun,
  rainbow,
}

class GardenItem {
  final int id;
  final GardenItemType type;
  final String gratitudeText;
  final DateTime createdAt;

  GardenItem({
    required this.id,
    required this.type,
    required this.gratitudeText,
    required this.createdAt,
  });

  String get emoji {
    switch (type) {
      case GardenItemType.flower:
        return ['🌸', '🌺', '🌻', '🌷', '🌹', '💐'][id % 6];
      case GardenItemType.tree:
        return ['🌳', '🌲', '🌴', '🎋'][id % 4];
      case GardenItemType.butterfly:
        return '🦋';
      case GardenItemType.bird:
        return ['🐦', '🕊️', '🦜'][id % 3];
      case GardenItemType.sun:
        return '☀️';
      case GardenItemType.rainbow:
        return '🌈';
    }
  }
}

class GratitudeGardenGame extends ConsumerStatefulWidget {
  const GratitudeGardenGame({Key? key}) : super(key: key);

  @override
  ConsumerState<GratitudeGardenGame> createState() =>
      _GratitudeGardenGameState();
}

class _GratitudeGardenGameState extends ConsumerState<GratitudeGardenGame> {
  final TextEditingController _gratitudeController = TextEditingController();

  @override
  void dispose() {
    _gratitudeController.dispose();
    super.dispose();
  }

  void _addGratitude() {
    if (_gratitudeController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Por favor, escreva sua gratidão'),
          backgroundColor: AppColors.coralWarning,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: AppTheme.radiusMedium),
        ),
      );
      return;
    }

    ref.read(gardenProvider.notifier).addGratitude(_gratitudeController.text);
    _gratitudeController.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('🌱 Sua gratidão foi plantada!'),
        backgroundColor: AppColors.mentaGreen,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: AppTheme.radiusMedium),
      ),
    );
  }

  void _showGratitudeDialog(GardenItem item) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: AppTheme.radiusMedium),
        title: Row(
          children: [
            Text(
              item.emoji,
              style: const TextStyle(fontSize: 32),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Sua Gratidão',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(AppConstants.paddingMedium),
              decoration: BoxDecoration(
                color: AppColors.lavandaLight.withOpacity(0.3),
                borderRadius: AppTheme.radiusMedium,
              ),
              child: Text(
                item.gratitudeText,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),
            const SizedBox(height: AppConstants.paddingMedium),
            Row(
              children: [
                const Icon(Icons.calendar_today,
                    size: 16, color: AppColors.greyMedium),
                const SizedBox(width: 8),
                Text(
                  '${item.createdAt.day}/${item.createdAt.month}/${item.createdAt.year}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.greyMedium,
                      ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Fechar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final garden = ref.watch(gardenProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('🌱 Jardim da Gratidão'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  shape: RoundedRectangleBorder(
                      borderRadius: AppTheme.radiusMedium),
                  title: const Text('Como Funciona'),
                  content: const Text(
                    'Escreva algo pelo qual você é grato e veja seu jardim crescer! '
                    'Cada gratidão planta uma nova flor, árvore ou criatura mágica.\n\n'
                    'Quanto mais você pratica gratidão, mais belo fica seu jardim! 🌸',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Entendi'),
                    ),
                  ],
                ),
              );
            },
            icon: const Icon(Icons.help_outline),
          ),
        ],
      ),
      body: Column(
        children: [
          // Stats header
          Container(
            margin: const EdgeInsets.all(AppConstants.paddingMedium),
            padding: const EdgeInsets.all(AppConstants.paddingMedium),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.lavandaPrimary,
                  AppColors.mentaGreen,
                ],
              ),
              borderRadius: AppTheme.radiusMedium,
              boxShadow: AppTheme.defaultShadow,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatColumn(
                    '🌱', 'Gratidões', garden.gratitudeCount.toString()),
                Container(
                    width: 1, height: 40, color: Colors.white.withOpacity(0.3)),
                _buildStatColumn('🌟', 'Nível', garden.level.toString()),
                Container(
                    width: 1, height: 40, color: Colors.white.withOpacity(0.3)),
                _buildStatColumn('🌸', 'Itens', garden.items.length.toString()),
              ],
            ),
          ),

          // Garden visualization
          Expanded(
            child: garden.items.isEmpty
                ? _buildEmptyGarden()
                : _buildGarden(garden.items),
          ),

          // Input area
          Container(
            padding: const EdgeInsets.all(AppConstants.paddingMedium),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: SafeArea(
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _gratitudeController,
                      decoration: InputDecoration(
                        hintText: 'Pelo que você é grato hoje?',
                        prefixIcon: const Icon(Icons.favorite,
                            color: AppColors.coralSecondary),
                        border: OutlineInputBorder(
                          borderRadius: AppTheme.radiusMedium,
                          borderSide: BorderSide.none,
                        ),
                        filled: true,
                        fillColor: AppColors.greyLight,
                      ),
                      maxLines: null,
                      textCapitalization: TextCapitalization.sentences,
                    ),
                  ),
                  const SizedBox(width: AppConstants.paddingSmall),
                  FloatingActionButton(
                    onPressed: _addGratitude,
                    backgroundColor: AppColors.mentaGreen,
                    child: const Icon(Icons.add),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatColumn(String emoji, String label, String value) {
    return Column(
      children: [
        Text(emoji, style: const TextStyle(fontSize: 24)),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.white.withOpacity(0.9),
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyGarden() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            '🌱',
            style: TextStyle(fontSize: 80),
          )
              .animate(onPlay: (controller) => controller.repeat())
              .shimmer(duration: 2000.ms),
          const SizedBox(height: AppConstants.paddingLarge),
          Text(
            'Seu jardim está vazio',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: AppConstants.paddingSmall),
          Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.paddingXLarge),
            child: Text(
              'Escreva sua primeira gratidão e veja\nseu jardim começar a florescer! 🌸',
              style: Theme.of(context).textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGarden(List<GardenItem> items) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.bluLight.withOpacity(0.3),
            AppColors.mentaLight.withOpacity(0.5),
            AppColors.mentaGreen.withOpacity(0.2),
          ],
        ),
      ),
      child: GridView.builder(
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
        ),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return GestureDetector(
            onTap: () => _showGratitudeDialog(item),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.7),
                borderRadius: AppTheme.radiusMedium,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.lavandaPrimary.withOpacity(0.2),
                    blurRadius: 8,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  item.emoji,
                  style: const TextStyle(fontSize: 40),
                ),
              ),
            )
                .animate()
                .fadeIn(delay: (index * 100).ms)
                .scale(delay: (index * 100).ms)
                .shimmer(duration: 3000.ms, delay: (index * 200).ms),
          );
        },
      ),
    );
  }
}
