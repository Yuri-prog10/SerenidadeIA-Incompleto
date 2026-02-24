class AppConstants {
  AppConstants._();

  static const double paddingXSmall = 4.0;
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingXLarge = 32.0;

  static const double iconSmall = 16.0;
  static const double iconMedium = 24.0;
  static const double iconLarge = 32.0;
  static const double iconXLarge = 48.0;

  static const double borderRadiusSmall = 8.0;
  static const double borderRadiusMedium = 16.0;
  static const double borderRadiusLarge = 24.0;
  static const double borderRadiusXLarge = 32.0;

  static const Duration animationFastDuration = Duration(milliseconds: 150);
  static const Duration animationNormalDuration = Duration(milliseconds: 300);
  static const Duration animationSlowDuration = Duration(milliseconds: 600);
  static const Duration animationExtraSlowDuration = Duration(seconds: 1);

  static const double elevationNone = 0.0;
  static const double elevationLow = 2.0;
  static const double elevationMedium = 4.0;
  static const double elevationHigh = 8.0;

  /// Altura padrão do app bar
  static const double appBarHeight = 56.0;

  /// Altura padrão da bottom nav bar
  static const double bottomNavBarHeight = 80.0;

  // ========== BREAKPOINTS RESPONSIVOS (para futura implementação) ==========
  /// Largura máxima para mobile
  static const double mobileMaxWidth = 600.0;

  /// Largura máxima para tablet
  static const double tabletMaxWidth = 1200.0;

  // ========== API & NETWORKING ==========
  /// Timeout padrão para requisições HTTP (30 segundos)
  static const Duration httpTimeout = Duration(seconds: 30);

  /// Retry attempts padrão
  static const int maxRetryAttempts = 3;
}
