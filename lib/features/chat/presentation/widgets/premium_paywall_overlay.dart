import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serenidadeia/core/constants/constants.dart';
import 'package:serenidadeia/core/theme/theme.dart';
import 'package:serenidadeia/features/chat/data/providers/subscription_provider.dart';

class PremiumPaywallOverlay extends ConsumerWidget {
  const PremiumPaywallOverlay({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Stack(
      children: [
        // ===== BACKGROUND BLUR + OVERLAY =====
        Container(
          color: Colors.black.withOpacity(0.3),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
            child: Container(color: Colors.transparent),
          ),
        ),

        // ===== PAYWALL CARD CENTER =====
        Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.paddingLarge),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // ===== STAR ICON ANIMATED =====
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [
                          AppColors.lavandaLight.withOpacity(0.3),
                          AppColors.bluSereneLight.withOpacity(0.3),
                        ],
                      ),
                    ),
                    child: const Icon(
                      Icons.star_rounded,
                      size: 48,
                      color: AppColors.lavandaPrimary,
                    ),
                  )
                      .animate(onPlay: (controller) => controller.repeat())
                      .scale(
                        begin: const Offset(1, 1),
                        end: const Offset(1.1, 1.1),
                        duration: const Duration(milliseconds: 2000),
                        curve: Curves.easeInOut,
                      )
                      .then()
                      .scale(
                        begin: const Offset(1.1, 1.1),
                        end: const Offset(1, 1),
                        duration: const Duration(milliseconds: 2000),
                        curve: Curves.easeInOut,
                      ),

                  const SizedBox(height: AppConstants.paddingLarge),

                  // ===== MAIN PAYWALL CARD =====
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: AppTheme.radiusLarge,
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          AppColors.whitePure,
                          AppColors.whitePure.withOpacity(0.8),
                        ],
                      ),
                      border: Border.all(
                        color: AppColors.lavandaPrimary.withOpacity(0.3),
                        width: 1.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.lavandaPrimary.withOpacity(0.15),
                          blurRadius: 24,
                          offset: const Offset(0, 12),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(AppConstants.paddingXLarge),
                      child: Column(
                        children: [
                          // ===== TITLE =====
                          Text(
                            '🔓 Desbloqueie o Mentor IA',
                            textAlign: TextAlign.center,
                            style: Theme.of(context)
                                .textTheme
                                .headlineMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.greyDark,
                                  height: 1.3,
                                ),
                          )
                              .animate()
                              .fadeIn(
                                  duration: const Duration(milliseconds: 400))
                              .slideY(
                                begin: -0.3,
                                end: 0,
                                duration: const Duration(milliseconds: 400),
                                curve: Curves.easeOutCubic,
                              ),

                          const SizedBox(height: AppConstants.paddingMedium),

                          // ===== SUBTITLE =====
                          Text(
                            'Converse com uma psicóloga IA empática e experiente. Suporte 24/7 para sua ansiedade.',
                            textAlign: TextAlign.center,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: AppColors.greyMedium,
                                  height: 1.5,
                                ),
                          ).animate().fadeIn(
                                delay: const Duration(milliseconds: 150),
                                duration: const Duration(milliseconds: 400),
                              ),

                          const SizedBox(height: AppConstants.paddingXLarge),

                          // ===== BENEFITS LIST =====
                          ..._buildBenefitsList(context),

                          const SizedBox(height: AppConstants.paddingXLarge),

                          // ===== PRICE BOX =====
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: AppTheme.radiusMedium,
                              gradient: LinearGradient(
                                colors: [
                                  AppColors.lavandaLight.withOpacity(0.3),
                                  AppColors.mentaGreenLight.withOpacity(0.3),
                                ],
                              ),
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppConstants.paddingLarge,
                              vertical: AppConstants.paddingMedium,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'R\$ 29,90',
                                  style: Theme.of(context)
                                      .textTheme
                                      .displaySmall
                                      ?.copyWith(
                                        fontWeight: FontWeight.w800,
                                        color: AppColors.lavandaPrimary,
                                      ),
                                ),
                                const SizedBox(
                                    width: AppConstants.paddingSmall),
                                Text(
                                  '/mês',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        color: AppColors.greyMedium,
                                      ),
                                ),
                              ],
                            ),
                          )
                              .animate()
                              .fadeIn(
                                delay: const Duration(milliseconds: 300),
                                duration: const Duration(milliseconds: 400),
                              )
                              .scale(
                                begin: const Offset(0.9, 0.9),
                                end: const Offset(1, 1),
                                delay: const Duration(milliseconds: 300),
                                duration: const Duration(milliseconds: 400),
                                curve: Curves.elasticOut,
                              ),

                          const SizedBox(height: AppConstants.paddingXLarge),

                          // ===== CTA BUTTON =====
                          SizedBox(
                            width: double.infinity,
                            height: 56,
                            child: ElevatedButton(
                              onPressed: () {
                                // Ativa premium para teste
                                ref.read(isPremiumProvider.notifier).state =
                                    true;
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: const Text(
                                        '✅ Parabéns! Seu acesso Premium foi ativado!'),
                                    backgroundColor: AppColors.mentaGreen,
                                    duration: const Duration(seconds: 3),
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.lavandaPrimary,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: AppTheme.radiusMedium,
                                ),
                              ),
                              child: Text(
                                'Ativar Premium Agora',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.whitePure,
                                    ),
                              ),
                            ),
                          )
                              .animate()
                              .fadeIn(
                                delay: const Duration(milliseconds: 450),
                                duration: const Duration(milliseconds: 400),
                              )
                              .slideY(
                                begin: 0.3,
                                end: 0,
                                delay: const Duration(milliseconds: 450),
                                duration: const Duration(milliseconds: 400),
                                curve: Curves.easeOutCubic,
                              ),

                          const SizedBox(height: AppConstants.paddingMedium),

                          // ===== RESTORE PURCHASE BUTTON =====
                          TextButton(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content:
                                      Text('Verificando compras anteriores...'),
                                  duration: Duration(seconds: 2),
                                ),
                              );
                            },
                            child: Text(
                              'Já tenho uma assinatura',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                    color: AppColors.lavandaPrimary,
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                          ),

                          // ===== DISCLAIMER =====
                          const SizedBox(height: AppConstants.paddingMedium),
                          Container(
                            padding: const EdgeInsets.all(
                                AppConstants.paddingMedium),
                            decoration: BoxDecoration(
                              borderRadius: AppTheme.radiusSmall,
                              color: AppColors.errorSoft.withOpacity(0.1),
                            ),
                            child: Text(
                              '⚠️ Aviso Legal: O Mentor IA não substitui atendimento médico profissional. Em caso de crise, procure ajuda imediata.',
                              textAlign: TextAlign.center,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                    color: AppColors.errorDark,
                                    fontStyle: FontStyle.italic,
                                  ),
                            ),
                          ).animate().fadeIn(
                                delay: const Duration(milliseconds: 550),
                                duration: const Duration(milliseconds: 300),
                              ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ).animate().fadeIn(duration: const Duration(milliseconds: 300)),
      ],
    );
  }

  // ===== BENEFITS LIST BUILDER =====
  List<Widget> _buildBenefitsList(BuildContext context) {
    final benefits = [
      '💭 Conversas 24/7 com IA empática',
      '🛡️ Privacidade e confidencialidade garantidas',
      '📊 Análise de padrões de ansiedade',
      '🎯 Técnicas personalizadas de bem-estar',
    ];

    return benefits.asMap().entries.map((entry) {
      final index = entry.key;
      final benefit = entry.value;

      return Padding(
        padding: const EdgeInsets.only(bottom: AppConstants.paddingMedium),
        child: Row(
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    AppColors.lavandaPrimary,
                    AppColors.bluSerenePrimary
                  ],
                ),
              ),
              alignment: Alignment.center,
              child: const Text(
                '✓',
                style: TextStyle(
                  color: AppColors.whitePure,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: AppConstants.paddingMedium),
            Expanded(
              child: Text(
                benefit,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.greyDark,
                      fontWeight: FontWeight.w500,
                    ),
              ),
            ),
          ],
        ),
      )
          .animate()
          .fadeIn(
            delay: Duration(milliseconds: 200 + (index * 100)),
            duration: const Duration(milliseconds: 400),
          )
          .slideX(
            begin: -0.2,
            end: 0,
            delay: Duration(milliseconds: 200 + (index * 100)),
            duration: const Duration(milliseconds: 400),
          );
    }).toList();
  }
}
