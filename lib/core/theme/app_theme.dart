import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTheme {
  AppTheme._();

  static const BorderRadius radiusSmall = BorderRadius.all(Radius.circular(8));
  static const BorderRadius radiusMedium =
      BorderRadius.all(Radius.circular(16));
  static const BorderRadius radiusLarge = BorderRadius.all(Radius.circular(24));
  static const BorderRadius radiusExtraLarge =
      BorderRadius.all(Radius.circular(32));

  static const BoxShadow shadowExtraLight = BoxShadow(
    color: Color(0x1F000000),
    blurRadius: 4,
    offset: Offset(0, 2),
  );

  static const BoxShadow shadowLight = BoxShadow(
    color: Color(0x26000000),
    blurRadius: 8,
    offset: Offset(0, 4),
  );

  static const BoxShadow shadowMedium = BoxShadow(
    color: Color(0x33000000),
    blurRadius: 12,
    offset: Offset(0, 6),
  );

  static const List<BoxShadow> defaultShadow = [shadowLight];

  static ThemeData get lightTheme {
    final baseTextTheme = GoogleFonts.poppinsTextTheme();

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: AppColors.lavandaPrimary,
      scaffoldBackgroundColor: AppColors.whiteOffWhite,

      colorScheme: const ColorScheme.light(
        primary: AppColors.lavandaPrimary,
        secondary: AppColors.mentaGreen,
        tertiary: AppColors.bluSerene,
        surface: AppColors.whitePure,
        background: AppColors.whiteOffWhite,
        error: AppColors.errorSoft,
        onPrimary: AppColors.whitePure,
        onSecondary: AppColors.whitePure,
        onTertiary: AppColors.whitePure,
        onSurface: AppColors.greyDark,
        onBackground: AppColors.greyDark,
        onError: AppColors.whitePure,
      ),

      textTheme: baseTextTheme.copyWith(
        displayLarge: baseTextTheme.displayLarge?.copyWith(
          fontSize: 32,
          fontWeight: FontWeight.w700,
          color: AppColors.greyDark,
          letterSpacing: -0.5,
        ),
        displayMedium: baseTextTheme.displayMedium?.copyWith(
          fontSize: 28,
          fontWeight: FontWeight.w700,
          color: AppColors.greyDark,
        ),
        displaySmall: baseTextTheme.displaySmall?.copyWith(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: AppColors.greyDark,
        ),

        headlineLarge: baseTextTheme.headlineLarge?.copyWith(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: AppColors.greyDark,
        ),
        headlineMedium: baseTextTheme.headlineMedium?.copyWith(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: AppColors.greyDark,
        ),
        headlineSmall: baseTextTheme.headlineSmall?.copyWith(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: AppColors.greyDark,
        ),

        titleLarge: baseTextTheme.titleLarge?.copyWith(
          fontSize: 18,
          fontWeight: FontWeight.w500,
          color: AppColors.greyDark,
        ),
        titleMedium: baseTextTheme.titleMedium?.copyWith(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: AppColors.greyDark,
        ),
        titleSmall: baseTextTheme.titleSmall?.copyWith(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: AppColors.greyDark,
        ),

        bodyLarge: baseTextTheme.bodyLarge?.copyWith(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: AppColors.greyDark,
          height: 1.5,
        ),
        bodyMedium: baseTextTheme.bodyMedium?.copyWith(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: AppColors.greyDark,
          height: 1.5,
        ),
        bodySmall: baseTextTheme.bodySmall?.copyWith(
          fontSize: 12,
          fontWeight: FontWeight.w400,
          color: AppColors.greyMedium,
          height: 1.4,
        ),

        // Label Styles (labels, buttons)
        labelLarge: baseTextTheme.labelLarge?.copyWith(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: AppColors.greyDark,
          letterSpacing: 0.1,
        ),
        labelMedium: baseTextTheme.labelMedium?.copyWith(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: AppColors.greyMedium,
        ),
        labelSmall: baseTextTheme.labelSmall?.copyWith(
          fontSize: 11,
          fontWeight: FontWeight.w500,
          color: AppColors.greyMedium,
        ),
      ),

      // ===== APPBAR THEME =====
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.whiteOffWhite,
        elevation: 0,
        centerTitle: false,
        scrolledUnderElevation: 0,
        iconTheme: const IconThemeData(color: AppColors.greyDark),
        titleTextStyle: GoogleFonts.poppins(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: AppColors.greyDark,
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.lavandaPrimary,
          foregroundColor: AppColors.whitePure,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: radiusSmall),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          textStyle: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.lavandaPrimary,
          shape: RoundedRectangleBorder(borderRadius: radiusSmall),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          textStyle: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.lavandaPrimary,
          side: const BorderSide(color: AppColors.lavandaLight),
          shape: RoundedRectangleBorder(borderRadius: radiusSmall),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          textStyle: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.greyExtraLight,
        hintStyle: GoogleFonts.poppins(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: AppColors.greyMedium,
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: radiusSmall,
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: radiusSmall,
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: radiusSmall,
          borderSide:
              const BorderSide(color: AppColors.lavandaPrimary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: radiusSmall,
          borderSide: const BorderSide(color: AppColors.errorSoft, width: 2),
        ),
      ),

      cardTheme: CardThemeData(
        color: AppColors.whitePure,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: radiusMedium),
        shadowColor: const Color(0x1F000000),
        margin: EdgeInsets.zero,
      ),

      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: AppColors.whitePure,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
        elevation: 0,
        surfaceTintColor: Colors.transparent,
      ),

      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.whitePure,
        shape: RoundedRectangleBorder(borderRadius: radiusLarge),
        elevation: 0,
        surfaceTintColor: Colors.transparent,
      ),

      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.lavandaPrimary,
        foregroundColor: AppColors.whitePure,
        elevation: 2,
        shape: const CircleBorder(),
      ),

      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.whitePure,
        selectedItemColor: AppColors.lavandaPrimary,
        unselectedItemColor: AppColors.greyMedium,
        elevation: 0,
        type: BottomNavigationBarType.fixed,
        selectedLabelStyle: GoogleFonts.poppins(
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: GoogleFonts.poppins(
          fontSize: 12,
          fontWeight: FontWeight.w400,
        ),
      ),

      chipTheme: ChipThemeData(
        backgroundColor: AppColors.lavandaLight,
        selectedColor: AppColors.lavandaPrimary,
        labelStyle: GoogleFonts.poppins(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: AppColors.greyDark,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        shape: RoundedRectangleBorder(borderRadius: radiusSmall),
      ),

      sliderTheme: SliderThemeData(
        activeTrackColor: AppColors.lavandaPrimary,
        inactiveTrackColor: AppColors.lavandaLight,
        thumbColor: AppColors.lavandaPrimary,
        overlayColor: AppColors.lavandaPrimary.withOpacity(0.2),
        valueIndicatorColor: AppColors.lavandaPrimary,
      ),

      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.lavandaPrimary,
        linearMinHeight: 4,
      ),
    );
  }

  static ThemeData get darkTheme {
    return lightTheme;
  }
}

extension ThemeExtension on BuildContext {
  ThemeData get appTheme => Theme.of(this);
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;
}
