import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serenidadeia/core/theme/theme.dart';
import 'package:serenidadeia/core/constants/constants.dart';
import 'package:serenidadeia/features/profile/data/providers/user_profile_provider.dart';
import 'package:serenidadeia/features/profile/presentation/pages/edit_profile_page.dart';
import 'package:serenidadeia/features/achievements/data/providers/achievements_provider.dart';
import 'package:serenidadeia/features/statistics/data/providers/statistics_provider.dart';
import 'package:serenidadeia/features/challenges/data/providers/challenges_provider.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userProfile = ref.watch(userProfileProvider);
    final achievementStats = ref.watch(achievementsStatsProvider);
    final stats = ref.watch(statisticsProvider);
    final totalPoints = ref.watch(totalPointsProvider);

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      child: Column(
        children: [
          // PROFILE HEADER
          _buildProfileHeader(context, userProfile, totalPoints)
              .animate()
              .fadeIn(duration: 400.ms)
              .slideY(begin: -0.2, end: 0),

          const SizedBox(height: AppConstants.paddingLarge),

          // STATS CARDS
          _buildStatsRow(context, achievementStats, stats)
              .animate(delay: 200.ms)
              .fadeIn()
              .slideY(begin: 0.1, end: 0),

          const SizedBox(height: AppConstants.paddingLarge),

          // SETTINGS SECTION
          _buildSectionTitle(context, '⚙️ Configurações'),
          const SizedBox(height: AppConstants.paddingMedium),

          _buildSettingsTile(
            context,
            icon: Icons.person,
            title: 'Editar Perfil',
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const EditProfilePage()),
            ),
            delayMs: 250,
          ),

          _buildSettingsTile(
            context,
            icon: Icons.palette,
            title: 'Tema',
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Claro',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.greyMedium,
                      ),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.arrow_forward_ios, size: 16),
              ],
            ),
            onTap: () {},
            delayMs: 300,
          ),

          _buildSettingsTile(
            context,
            icon: Icons.notifications,
            title: 'Notificações',
            trailing: Switch(
              value: true,
              onChanged: (value) {},
              activeColor: AppColors.lavandaPrimary,
            ),
            onTap: null,
            delayMs: 350,
          ),

          _buildSettingsTile(
            context,
            icon: Icons.language,
            title: 'Idioma',
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Português',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.greyMedium,
                      ),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.arrow_forward_ios, size: 16),
              ],
            ),
            onTap: () {},
            delayMs: 400,
          ),

          const SizedBox(height: AppConstants.paddingLarge),

          // SUPPORT SECTION
          _buildSectionTitle(context, '💬 Suporte'),
          const SizedBox(height: AppConstants.paddingMedium),

          _buildSettingsTile(
            context,
            icon: Icons.help_outline,
            title: 'Central de Ajuda',
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {},
            delayMs: 450,
          ),

          _buildSettingsTile(
            context,
            icon: Icons.feedback_outlined,
            title: 'Enviar Feedback',
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {},
            delayMs: 500,
          ),

          _buildSettingsTile(
            context,
            icon: Icons.star_outline,
            title: 'Avaliar App',
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {},
            delayMs: 550,
          ),

          const SizedBox(height: AppConstants.paddingLarge),

          // ABOUT SECTION
          _buildSectionTitle(context, 'ℹ️ Sobre'),
          const SizedBox(height: AppConstants.paddingMedium),

          _buildSettingsTile(
            context,
            icon: Icons.info_outline,
            title: 'Sobre o App',
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () => _showAboutDialog(context),
            delayMs: 600,
          ),

          _buildSettingsTile(
            context,
            icon: Icons.privacy_tip_outlined,
            title: 'Privacidade',
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {},
            delayMs: 650,
          ),

          _buildSettingsTile(
            context,
            icon: Icons.description_outlined,
            title: 'Termos de Uso',
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {},
            delayMs: 700,
          ),

          const SizedBox(height: AppConstants.paddingLarge),

          // VERSION
          Text(
            'Versão 1.0.0',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.greyMedium,
                ),
          ).animate(delay: 750.ms).fadeIn(),

          const SizedBox(height: AppConstants.paddingMedium),
        ],
      ),
    );
  }

  Widget _buildProfileHeader(
      BuildContext context, UserProfile profile, int points) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.paddingLarge),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.lavandaPrimary.withOpacity(0.2),
            AppColors.bluSerene.withOpacity(0.2),
          ],
        ),
        borderRadius: AppTheme.radiusLarge,
        boxShadow: AppTheme.defaultShadow,
      ),
      child: Column(
        children: [
          // Avatar with image support
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.lavandaPrimary,
                width: 3,
              ),
            ),
            child: CircleAvatar(
              radius: 50,
              backgroundColor: AppColors.lavandaLight,
              backgroundImage: profile.profileImage != null
                  ? MemoryImage(profile.profileImage!)
                  : null,
              child: profile.profileImage == null
                  ? Text(
                      profile.avatarEmoji ?? profile.name[0].toUpperCase(),
                      style:
                          Theme.of(context).textTheme.displayMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: AppColors.lavandaPrimary,
                              ),
                    )
                  : null,
            ),
          )
              .animate(onPlay: (controller) => controller.repeat())
              .shimmer(duration: 2000.ms, color: Colors.white.withOpacity(0.3)),

          const SizedBox(height: AppConstants.paddingMedium),

          Text(
            profile.name,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),

          if (profile.bio.isNotEmpty) ...[
            const SizedBox(height: AppConstants.paddingSmall),
            Text(
              profile.bio,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.greyMedium,
                  ),
              textAlign: TextAlign.center,
            ),
          ],

          const SizedBox(height: AppConstants.paddingSmall),

          // Points badge
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.paddingMedium,
              vertical: AppConstants.paddingSmall,
            ),
            decoration: BoxDecoration(
              color: AppColors.lavandaPrimary.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.star,
                  color: AppColors.lavandaPrimary,
                  size: 20,
                ),
                const SizedBox(width: 4),
                Text(
                  '$points Pontos',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.lavandaPrimary,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow(
    BuildContext context,
    Map<String, dynamic> achievementStats,
    Map<String, dynamic> stats,
  ) {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            context,
            icon: Icons.emoji_events,
            label: 'Conquistas',
            value:
                '${achievementStats['unlocked']}/${achievementStats['total']}',
            color: AppColors.lavandaPrimary,
          ),
        ),
        const SizedBox(width: AppConstants.paddingMedium),
        Expanded(
          child: _buildStatCard(
            context,
            icon: Icons.local_fire_department,
            label: 'Sequência',
            value: '${stats['currentStreak']} dias',
            color: const Color(0xFFFF6B6B),
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: AppTheme.radiusMedium,
        border: Border.all(color: color.withOpacity(0.3), width: 2),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 32),
          const SizedBox(height: AppConstants.paddingSmall),
          Text(
            value,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
          ),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.greyMedium,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
      ),
    );
  }

  Widget _buildSettingsTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required Widget trailing,
    required VoidCallback? onTap,
    required int delayMs,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: AppConstants.paddingSmall),
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: AppTheme.radiusMedium,
          boxShadow: [
            BoxShadow(
              color: AppColors.greyLight.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.lavandaLight,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: AppColors.lavandaPrimary, size: 20),
            ),
            const SizedBox(width: AppConstants.paddingMedium),
            Expanded(
              child: Text(
                title,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
              ),
            ),
            trailing,
          ],
        ),
      ),
    )
        .animate(delay: Duration(milliseconds: delayMs))
        .fadeIn(duration: 400.ms)
        .slideX(begin: 0.2, end: 0, curve: Curves.easeOutCubic);
  }

  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: AppTheme.radiusMedium,
        ),
        title: Row(
          children: [
            const Icon(Icons.favorite, color: AppColors.lavandaPrimary),
            const SizedBox(width: 8),
            Text(
              'SerenidadeIA',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Seu companheiro de calma e serenidade',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
            ),
            const SizedBox(height: AppConstants.paddingMedium),
            Text(
              'Um app completo para cuidar da sua saúde mental com:',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: AppConstants.paddingSmall),
            _buildFeatureItem('🧘 Meditações guiadas'),
            _buildFeatureItem('😊 Rastreamento de humor'),
            _buildFeatureItem('📊 Estatísticas detalhadas'),
            _buildFeatureItem('🏆 Sistema de conquistas'),
            _buildFeatureItem('🎯 Desafios diários'),
            _buildFeatureItem('🆘 Botão SOS para crises'),
            _buildFeatureItem('💬 Chat com IA psicológica'),
            const SizedBox(height: AppConstants.paddingMedium),
            Text(
              'Versão 1.0.0',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.greyMedium,
                  ),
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

  Widget _buildFeatureItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Text(
        text,
        style: const TextStyle(fontSize: 14),
      ),
    );
  }
}
