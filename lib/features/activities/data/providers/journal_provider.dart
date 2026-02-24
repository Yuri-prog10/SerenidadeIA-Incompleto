import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Modelo para representar uma entrada no diário
class JournalEntry {
  final String id;
  final String content;
  final DateTime createdAt;

  JournalEntry({
    required this.id,
    required this.content,
    required this.createdAt,
  });

  /// Retorna a data formatada como "15 de Jan"
  String get formattedDate {
    final months = [
      'Jan',
      'Fev',
      'Mar',
      'Abr',
      'Mai',
      'Jun',
      'Jul',
      'Ago',
      'Set',
      'Out',
      'Nov',
      'Dez'
    ];
    final day = createdAt.day;
    final month = months[createdAt.month - 1];
    return '$day de $month';
  }

  /// Retorna o horário formatado como "14:30"
  String get formattedTime {
    return '${createdAt.hour.toString().padLeft(2, '0')}:${createdAt.minute.toString().padLeft(2, '0')}';
  }
}

/// Notifier para gerenciar o estado do diário
class JournalNotifier extends StateNotifier<List<JournalEntry>> {
  JournalNotifier()
      : super([
          // Dados mockados iniciais
          JournalEntry(
            id: '1',
            content:
                'Hoje aprendi que devo ser mais gentil comigo mesmo. A jornada é tão importante quanto o destino.',
            createdAt: DateTime.now().subtract(const Duration(days: 2)),
          ),
          JournalEntry(
            id: '2',
            content:
                'Sou grato pela minha família, pelos amigos e pelas oportunidades que tenho todos os dias.',
            createdAt: DateTime.now().subtract(const Duration(days: 1)),
          ),
        ]);

  /// Adiciona uma nova entrada no diário
  void addEntry(String content) {
    final newEntry = JournalEntry(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      content: content,
      createdAt: DateTime.now(),
    );

    // Adiciona no início da lista (mais recente primeiro)
    state = [newEntry, ...state];
  }

  /// Remove uma entrada do diário
  void removeEntry(String id) {
    state = state.where((entry) => entry.id != id).toList();
  }
}

final journalProvider =
    StateNotifierProvider<JournalNotifier, List<JournalEntry>>(
  (ref) => JournalNotifier(),
);
