import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:serenidadeia/core/theme/theme.dart';
import 'package:serenidadeia/core/constants/constants.dart';

class ScaffoldWithNavBar extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const ScaffoldWithNavBar({
    required this.navigationShell,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteOffWhite,
      appBar: _buildAppBar(context),
      body: _buildBody(),
      bottomNavigationBar: _buildBottomNavBar(context),
    );
  }

  /// Constrói o AppBar customizado
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.whiteOffWhite,
      elevation: 0,
      centerTitle: false,
      title: const Text(
        'SerenidadeIA',
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: AppColors.greyDark,
        ),
      ),
      actions: [
        // Ícone de notificação (futuro)
        Padding(
          padding: const EdgeInsets.only(right: AppConstants.paddingMedium),
          child: Center(
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.lavandaLight,
                borderRadius: AppTheme.radiusSmall,
              ),
              child: const Icon(
                Icons.notifications_none,
                color: AppColors.lavandaPrimary,
                size: 20,
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// Constrói o body com transição suave
  Widget _buildBody() {
    return AnimatedSwitcher(
      duration: AppConstants.animationNormalDuration,
      transitionBuilder: (child, animation) {
        return FadeTransition(opacity: animation, child: child);
      },
      child: navigationShell,
    );
  }

  /// Constrói a BottomNavigationBar com 4 abas
  Widget _buildBottomNavBar(BuildContext context) {
    return Container(
      // Soft shadow acima da nav bar
      decoration: BoxDecoration(
        color: AppColors.whitePure,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: BottomNavigationBar(
        // ===== CONFIGURAÇÃO GERAL =====
        currentIndex: navigationShell.currentIndex,
        onTap: (index) => _onNavBarTapped(context, index),
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.transparent,
        elevation: 0,

        // ===== CORES =====
        selectedItemColor: AppColors.lavandaPrimary,
        unselectedItemColor: AppColors.greyMedium,

        // ===== TIPOGRAFIA =====
        selectedLabelStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: AppColors.lavandaPrimary,
        ),
        unselectedLabelStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w400,
          color: AppColors.greyMedium,
        ),

        // ===== ITEMS (4 ABAS) =====
        items: [
          /// ABA 1: HOME
          BottomNavigationBarItem(
            icon: _buildNavIcon(0, Icons.home_outlined, Icons.home),
            label: 'Início',
          ),

          /// ABA 2: ACTIVITIES
          BottomNavigationBarItem(
            icon: _buildNavIcon(1, Icons.lightbulb_outline, Icons.lightbulb),
            label: 'Atividades',
          ),

          /// ABA 3: CHAT
          BottomNavigationBarItem(
            icon: _buildNavIcon(2, Icons.chat_outlined, Icons.chat),
            label: 'Mentor IA',
          ),

          /// ABA 4: PROFILE
          BottomNavigationBarItem(
            icon: _buildNavIcon(3, Icons.person_outline, Icons.person),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }

  /// Constrói o ícone da nav bar com animação
  Widget _buildNavIcon(
    int index,
    IconData unselectedIcon,
    IconData selectedIcon,
  ) {
    final isSelected = navigationShell.currentIndex == index;

    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: isSelected ? AppColors.lavandaLight : Colors.transparent,
        borderRadius: AppTheme.radiusSmall,
      ),
      child: Icon(
        isSelected ? selectedIcon : unselectedIcon,
        size: 24,
      ),
    )
        .animate(
          onPlay: (controller) => controller.repeat(),
        )
        .scale(
          begin: Offset(isSelected ? 1.0 : 0.95, isSelected ? 1.0 : 0.95),
          end: Offset(isSelected ? 1.1 : 1.0, isSelected ? 1.1 : 1.0),
          duration: const Duration(milliseconds: 200),
        );
  }

  /// Handler para cliques na nav bar
  void _onNavBarTapped(BuildContext context, int index) {
    navigationShell.goBranch(
      index,
      // Manter estado ao trocar de aba
      initialLocation: index == navigationShell.currentIndex,
    );
  }
}
