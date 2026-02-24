/// SUBSCRIPTION PROVIDER - Riverpod
/// Gerencia o estado de assinatura Premium e mensagens do chat.
/// Para testes, mude isPremiumProvider para true/false.

import 'package:flutter_riverpod/flutter_riverpod.dart';

// ===================================================================
// PROVIDER: IS PREMIUM
// ===================================================================
/// Para testes, mude para true para ver o chat desbloqueado
final isPremiumProvider = StateProvider<bool>((ref) {
  return false; // ❌ BLOQUEADO - Mude para true para teste
});

// ===================================================================
// PROVIDER: SUBSCRIPTION PRICE
// ===================================================================
final subscriptionPriceProvider = StateProvider<String>((ref) {
  return 'R\$ 29,90/mês';
});

// ===================================================================
// PROVIDER: CHAT MESSAGES
// ===================================================================
final chatMessagesProvider =
    StateNotifierProvider<ChatMessagesNotifier, List<ChatMessage>>((ref) {
  return ChatMessagesNotifier();
});

// ===================================================================
// MODEL: CHAT MESSAGE
// ===================================================================
/// Modelo de mensagem do chat
class ChatMessage {
  final String id;
  final String text;
  final bool isUser;
  final DateTime timestamp;

  ChatMessage({
    required this.id,
    required this.text,
    required this.isUser,
    required this.timestamp,
  });
}

// ===================================================================
// NOTIFIER: CHAT MESSAGES
// ===================================================================
/// Notifier para gerenciar mensagens do chat
class ChatMessagesNotifier extends StateNotifier<List<ChatMessage>> {
  ChatMessagesNotifier()
      : super([
          ChatMessage(
            id: '1',
            text:
                'Olá! Sou seu Mentor IA, uma psicóloga virtual aqui para apoiá-lo na jornada contra a ansiedade. Como posso ajudá-lo hoje? 🌟',
            isUser: false,
            timestamp: DateTime.now().subtract(const Duration(minutes: 2)),
          ),
        ]);

  /// Adiciona uma nova mensagem ao chat
  void addMessage(String text, bool isUser) {
    final newMessage = ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      text: text,
      isUser: isUser,
      timestamp: DateTime.now(),
    );
    state = [...state, newMessage];

    // Simula resposta da IA após 1.5 segundos
    if (isUser) {
      Future.delayed(const Duration(milliseconds: 1500), () {
        final aiResponses = [
          'Entendo perfeitamente. Essa é uma sensação muito comum. Você já tentou alguma técnica de respiração? 🌬️',
          'Que ótimo você estar compartilhando isso comigo. Como você se sente neste momento? 💭',
          'Isso é muito importante para você? Gostaria de explorar mais a fundo? 🔍',
          'Você não está sozinho nessa jornada. Vamos trabalhar juntos para encontrar soluções. 💪',
          'Entendo sua preocupação. Vamos dar um passo de cada vez. O que mais te deixa ansioso hoje? 🤔',
          'Essa é uma ótima observação! Você já considerou tentar journaling para organizar seus pensamentos? 📝',
        ];
        final randomResponse =
            aiResponses[DateTime.now().millisecond % aiResponses.length];

        state = [
          ...state,
          ChatMessage(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            text: randomResponse,
            isUser: false,
            timestamp: DateTime.now(),
          )
        ];
      });
    }
  }

  /// Limpa todas as mensagens (para reset)
  void clearMessages() {
    state = [
      ChatMessage(
        id: '1',
        text: 'Olá! Sou seu Mentor IA. Como posso ajudá-lo hoje? 🌟',
        isUser: false,
        timestamp: DateTime.now(),
      ),
    ];
  }
}
