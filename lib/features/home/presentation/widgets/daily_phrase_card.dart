import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:serenidadeia/core/theme/theme.dart';
import 'package:serenidadeia/core/constants/constants.dart';

class DailyPhraseCard extends StatelessWidget {
  const DailyPhraseCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      // ===== DECORAÇÃO E ESTILO =====
      padding: const EdgeInsets.all(AppConstants.paddingLarge),
      decoration: BoxDecoration(
        borderRadius: AppTheme.radiusLarge,
        // Gradiente suave (Lavanda → Menta)
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.lavandaLight.withOpacity(0.6),
            AppColors.mentaGreenLight.withOpacity(0.4),
          ],
        ),
        // Soft shadow
        boxShadow: AppTheme.defaultShadow,
        // Glassmorphism effect (border com opacity)
        border: Border.all(
          color: AppColors.whitePure.withOpacity(0.3),
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // ===== ÍCONE DE ESTRELA =====
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.whitePure.withOpacity(0.8),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.star,
              color: Color(0xFFFFC107),
              size: 24,
            ),
          )
              .animate()
              .scale(
                delay: const Duration(milliseconds: 200),
                duration: const Duration(milliseconds: 600),
                begin: const Offset(0.0, 0.0),
                end: const Offset(1.0, 1.0),
                curve: Curves.elasticOut,
              )
              .then()
              .rotate(
                delay: const Duration(milliseconds: 600),
              ),

          const SizedBox(height: AppConstants.paddingMedium),

          // ===== TÍTULO "FRASE DO DIA" =====
          Text(
            'Frase do Dia',
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: AppColors.greyMedium,
                  letterSpacing: 1.0,
                  fontWeight: FontWeight.w500,
                ),
          ).animate().fadeIn(
                delay: const Duration(milliseconds: 100),
                duration: const Duration(milliseconds: 600),
              ),

          const SizedBox(height: AppConstants.paddingMedium),

          // ===== FRASE PRINCIPAL =====
          Text(
            '"A calma é um sinal de força\ne sabedoria."',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppColors.greyDark,
                  fontWeight: FontWeight.w600,
                  height: 1.6,
                  fontSize: 16,
                ),
          )
              .animate()
              .fadeIn(
                delay: const Duration(milliseconds: 300),
                duration: const Duration(milliseconds: 600),
              )
              .slideY(
                delay: const Duration(milliseconds: 300),
                begin: 0.3,
                end: 0,
                duration: const Duration(milliseconds: 600),
                curve: Curves.easeOut,
              ),

          const SizedBox(height: AppConstants.paddingMedium),

          // ===== AUTOR =====
          Text(
            '— Desconhecido',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppColors.greyMedium,
                  fontStyle: FontStyle.italic,
                ),
          ).animate().fadeIn(
                delay: const Duration(milliseconds: 500),
                duration: const Duration(milliseconds: 600),
              ),
        ],
      ),
    )
        .animate()
        .fadeIn(
          delay: const Duration(milliseconds: 200),
          duration: AppConstants.animationSlowDuration,
        )
        .slideY(
          delay: const Duration(milliseconds: 200),
          begin: 0.5,
          end: 0,
          duration: AppConstants.animationSlowDuration,
          curve: Curves.easeOut,
        );
  }
}
