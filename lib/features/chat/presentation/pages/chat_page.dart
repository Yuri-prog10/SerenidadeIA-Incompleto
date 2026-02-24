/// CHAT PAGE - Mentor IA
/// Página principal do Chat com verificação de assinatura Premium.
/// - isPremium = false → Mostra Paywall Overlay
/// - isPremium = true → Mostra Chat Interface

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serenidadeia/features/chat/data/providers/subscription_provider.dart';
import 'package:serenidadeia/features/chat/presentation/widgets/chat_interface.dart';
import 'package:serenidadeia/features/chat/presentation/widgets/premium_paywall_overlay.dart';

class ChatPage extends ConsumerWidget {
  const ChatPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isPremium = ref.watch(isPremiumProvider);

    return Scaffold(
      body: Stack(
        children: [
          // ===== CHAT INTERFACE (SEMPRE VISÍVEL) =====
          const ChatInterface(),

          // ===== PAYWALL OVERLAY (MOSTRA SE NÃO FOR PREMIUM) =====
          if (!isPremium) const PremiumPaywallOverlay(),
        ],
      ),
    );
  }
}
