import 'package:flutter/material.dart';

class AppColors {
  static const Color lavandaPrimary = Color(0xFFB8A3D4);
  static const Color lavandaDark = Color(0xFF9A7FB8);
  static const Color lavandaLight = Color(0xFFE8DDF5);
  static const Color lavandaExtraLight = Color(0xFFF5F1FC);

  static const Color mentaGreen = Color(0xFFA8D5BA);
  static const Color mentaGreenDark = Color(0xFF7CB9A0);
  static const Color mentaGreenLight = Color(0xFFE0F4E8);

  static const Color bluSerene = Color(0xFF9EC8D8);
  static const Color bluSereneDark = Color(0xFF6BA5C4);
  static const Color bluSereneLight = Color(0xFFD4E8F0);

  static const Color whiteOffWhite = Color(0xFFFBFAF7);
  static const Color whitePure = Color(0xFFFFFFFF);
  static const Color greyExtraLight = Color(0xFFF5F5F5);
  static const Color greyLight = Color(0xFFE0E0E0);
  static const Color greyMedium = Color(0xFF999999);
  static const Color greyDark = Color(0xFF333333);

  static const Color errorSoft = Color(0xFFE8A8A8);
  static const Color warningSoft = Color(0xFFF5D4D4);

  static const Color darkBg = Color(0xFF121212);
  static const Color darkSurface = Color(0xFF1E1E1E);

  static Color withOpacity(Color color, double opacity) {
    return color.withOpacity(opacity);
  }

  static const Map<String, Color> lightPalette = {
    'primary': lavandaPrimary,
    'secondary': mentaGreen,
    'tertiary': bluSerene,
    'background': whiteOffWhite,
    'surface': whitePure,
  };

  static const Color bluSerenePrimary = bluSerene;
  static const Color errorDark = Color(0xFFC74444);

  static const Color bluLight = bluSereneLight;
  static const Color mentaLight = mentaGreenLight;
  static const Color coralWarning = warningSoft;
  static const Color coralSecondary = Color(0xFFFF9B9B);
  static const Color peachSecondary = Color(0xFFFFCBA4);
}
