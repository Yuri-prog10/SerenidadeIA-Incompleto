/// Overlay premium bloqueando o chat quando usuário não é premium.
/// Design: Glassmorphism com animações suaves.

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:serenidadeia/core/theme/theme.dart';
import 'package:serenidadeia/core/constants/constants.dart';

class PaywallOverlay extends StatelessWidget {
  final VoidCallback onUpgradePressed;

  const PaywallOverlay({
    Key? key,
    required this.onUpgradePressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // ===== BACKDROP GLASSMORPHIC =====
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppColors.lavandaPrimary.withOpacity(0.6),
                AppColors.bluSerene.withOpacity(0.4),
              ],
            ),
          ),
        ).animate().fadeIn(duration: const Duration(milliseconds: 300)),

        // ===== CENTERED PAYWALL CARD =====
        Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.paddingMedium),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // LOCK ICON
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: AppColors.whitePure,
                      shape: BoxShape.circle,
                      boxShadow: AppTheme.defaultShadow,
                    ),
                    child: const Icon(
                      Icons.lock_outline,
                      size: 40,
                      color: Colors.amber,
                    ),
                  )
                      .animate()
                      .scale(
                        begin: 0.5,
                        duration: const Duration(milliseconds: 400),
                        curve: Curves.elasticOut,
                      )
                      .then()
                      .rotate(
                        duration: const Duration(milliseconds: 800),
                      ),
                  const SizedBox(height: AppConstants.paddingLarge),

                  // TITLE
                  Text(
                    '🤖 AI Mentor Premium',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: AppColors.whitePure,
                          fontWeight: FontWeight.w700,
                        ),
                  )
                      .animate()
                      .fadeIn(
                        delay: const Duration(milliseconds: 100),
                        duration: const Duration(milliseconds: 400),
                      )
                      .slideY(
                        begin: 0.3,
                        delay: const Duration(milliseconds: 100),
                        duration: const Duration(milliseconds: 400),
                        curve: Curves.easeOut,
                      ),
                  const SizedBox(height: AppConstants.paddingMedium),

                  // SUBTITLE
                  Text(
                    'Converse com nosso psicólogo virtual especializado em ansiedade',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.whitePure.withOpacity(0.9),
                        ),
                  )
                      .animate()
                      .fadeIn(
                        delay: const Duration(milliseconds: 200),
                        duration: const Duration(milliseconds: 400),
                      )
                      .slideY(
                        begin: 0.2,
                        delay: const Duration(milliseconds: 200),
                        duration: const Duration(milliseconds: 400),
                        curve: Curves.easeOut,
                      ),
                  const SizedBox(height: AppConstants.paddingXLarge),

                  // FEATURE LIST
                  Container(
                    padding: const EdgeInsets.all(AppConstants.paddingMedium),
                    decoration: BoxDecoration(
                      color: AppColors.whitePure.withOpacity(0.1),
                      borderRadius: AppTheme.radiusMedium,
                      border: Border.all(
                        color: AppColors.whitePure.withOpacity(0.2),
                        width: 1.5,
                      ),
                    ),
                    child: Column(
                      children: [
                        _buildFeatureItem(
                            context, '✨', 'Respostas personalizadas'),
                        const SizedBox(height: AppConstants.paddingMedium),
                        _buildFeatureItem(context, '🎯',
                            'Técnicas específicas para ansiedade'),
                        const SizedBox(height: AppConstants.paddingMedium),
                        _buildFeatureItem(context, '💪', 'Suporte 24/7'),
                        const SizedBox(height: AppConstants.paddingMedium),
                        _buildFeatureItem(
                            context, '🔒', 'Histórico seguro de conversa'),
                      ],
                    ),
                  )
                      .animate()
                      .fadeIn(
                        delay: const Duration(milliseconds: 300),
                        duration: const Duration(milliseconds: 400),
                      )
                      .slideY(
                        begin: 0.2,
                        delay: const Duration(milliseconds: 300),
                        duration: const Duration(milliseconds: 400),
                        curve: Curves.easeOut,
                      ),
                  const SizedBox(height: AppConstants.paddingXLarge),

                  // PRICING INFO
                  Container(
                    padding: const EdgeInsets.all(AppConstants.paddingMedium),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          AppColors.mentaGreen.withOpacity(0.2),
                          AppColors.bluSerene.withOpacity(0.2),
                        ],
                      ),
                      borderRadius: AppTheme.radiusMedium,
                      border: Border.all(
                        color: AppColors.whitePure.withOpacity(0.3),
                        width: 1.5,
                      ),
                    ),
                    child: Column(
                      children: [
                        Text(
                          'R\$ 19,90',
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(
                                color: AppColors.whitePure,
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'por mês • Cancele quando quiser',
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: AppColors.whitePure.withOpacity(0.7),
                                  ),
                        ),
                      ],
                    ),
                  ).animate().fadeIn(
                        delay: const Duration(milliseconds: 400),
                        duration: const Duration(milliseconds: 400),
                      ),
                  const SizedBox(height: AppConstants.paddingXLarge),

                  // UPGRADE BUTTON
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: onUpgradePressed,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.mentaGreen,
                        padding: const EdgeInsets.symmetric(
                            vertical: AppConstants.paddingMedium),
                        shape: RoundedRectangleBorder(
                          borderRadius: AppTheme.radiusMedium,
                        ),
                        elevation: 8,
                        shadowColor: AppColors.mentaGreen.withOpacity(0.4),
                      ),
                      child: Text(
                        'Desbloquear Acesso',
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  color: AppColors.whitePure,
                                  fontWeight: FontWeight.w700,
                                ),
                      ),
                    ),
                  )
                      .animate()
                      .fadeIn(
                        delay: const Duration(milliseconds: 500),
                        duration: const Duration(milliseconds: 400),
                      )
                      .slideY(
                        begin: 0.3,
                        delay: const Duration(milliseconds: 500),
                        duration: const Duration(milliseconds: 400),
                        curve: Curves.easeOut,
                      ),
                  const SizedBox(height: AppConstants.paddingMedium),

                  // DISCLAIMER
                  Text(
                    'Teste grátis por 7 dias. Sem necessidade de cartão de crédito.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.whitePure.withOpacity(0.6),
                          fontStyle: FontStyle.italic,
                        ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// Widget para cada feature na lista
  Widget _buildFeatureItem(BuildContext context, String emoji, String text) {
    return Row(
      children: [
        Text(
          emoji,
          style: const TextStyle(fontSize: 20),
        ),
        const SizedBox(width: AppConstants.paddingMedium),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.whitePure.withOpacity(0.9),
                ),
          ),
        ),
      ],
    );
  }
}
