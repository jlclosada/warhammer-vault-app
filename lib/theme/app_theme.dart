import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// A class that contains all theme configurations for the Warhammer collection management application.
/// Implements "Imperial Gothic Minimalism" design system with "Obsidian Imperium" color palette.
class AppTheme {
  AppTheme._();

  // Obsidian Imperium Color Palette
  static const Color primaryObsidian =
      Color(0xFF1A1A1A); // Deep obsidian for main backgrounds
  static const Color secondaryElevated =
      Color(0xFF2D2D30); // Elevated surface color for cards and modals
  static const Color accentImperialGold =
      Color(0xFFD4AF37); // Imperial gold for CTAs and premium features
  static const Color successForest =
      Color(0xFF4A7C59); // Muted forest green for completed transactions
  static const Color warningDarkGold =
      Color(0xFFB8860B); // Dark gold for auction endings and notifications
  static const Color errorCrimson =
      Color(0xFF8B0000); // Deep crimson for critical actions
  static const Color textPrimary =
      Color(0xFFFFFFFF); // Pure white for primary content
  static const Color textSecondary =
      Color(0xFFB0B0B0); // Light gray for supporting information
  static const Color textTertiary =
      Color(0xFF808080); // Medium gray for captions and inactive states
  static const Color surfaceVariant =
      Color(0xFF3A3A3C); // Subtle variation for input fields

  // Additional theme colors for comprehensive theming
  static const Color cardElevated = Color(0xFF2A2A2D);
  static const Color dialogBackground = Color(0xFF2D2D30);
  static const Color dividerColor = Color(0xFF404040);
  static const Color shadowColor = Color(0x1A000000);
  static const Color overlayColor = Color(0x80000000);

  /// Dark theme (primary theme for the application)
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    colorScheme: ColorScheme(
      brightness: Brightness.dark,
      primary: accentImperialGold,
      onPrimary: primaryObsidian,
      primaryContainer: warningDarkGold,
      onPrimaryContainer: textPrimary,
      secondary: secondaryElevated,
      onSecondary: textPrimary,
      secondaryContainer: surfaceVariant,
      onSecondaryContainer: textSecondary,
      tertiary: successForest,
      onTertiary: textPrimary,
      tertiaryContainer: Color(0xFF3A5A47),
      onTertiaryContainer: textPrimary,
      error: errorCrimson,
      onError: textPrimary,
      surface: primaryObsidian,
      onSurface: textPrimary,
      onSurfaceVariant: textSecondary,
      outline: dividerColor,
      outlineVariant: Color(0xFF2A2A2A),
      shadow: shadowColor,
      scrim: overlayColor,
      inverseSurface: textPrimary,
      onInverseSurface: primaryObsidian,
      inversePrimary: warningDarkGold,
    ),
    scaffoldBackgroundColor: primaryObsidian,
    cardColor: cardElevated,
    dividerColor: dividerColor,

    // AppBar Theme - Gothic minimalism with subtle elevation
    appBarTheme: AppBarTheme(
      backgroundColor: primaryObsidian,
      foregroundColor: textPrimary,
      elevation: 2.0,
      shadowColor: shadowColor,
      centerTitle: true,
      titleTextStyle: GoogleFonts.cinzel(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: textPrimary,
        letterSpacing: 0.5,
      ),
      iconTheme: IconThemeData(
        color: accentImperialGold,
        size: 24,
      ),
      actionsIconTheme: IconThemeData(
        color: accentImperialGold,
        size: 24,
      ),
    ),

    // Card Theme - Progressive collection cards with subtle elevation
    cardTheme: CardTheme(
      color: cardElevated,
      elevation: 2.0,
      shadowColor: shadowColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    ),

    // Bottom Navigation Theme - Adaptive navigation with contextual actions
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: secondaryElevated,
      selectedItemColor: accentImperialGold,
      unselectedItemColor: textTertiary,
      type: BottomNavigationBarType.fixed,
      elevation: 8.0,
      selectedLabelStyle: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
      unselectedLabelStyle: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w400,
      ),
    ),

    // Floating Action Button - Imperial gold accent
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: accentImperialGold,
      foregroundColor: primaryObsidian,
      elevation: 4.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
      ),
    ),

    // Button Themes - Gothic-inspired with premium feel
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: primaryObsidian,
        backgroundColor: accentImperialGold,
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        elevation: 2.0,
        shadowColor: shadowColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        textStyle: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.5,
        ),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: accentImperialGold,
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        side: BorderSide(color: accentImperialGold.withAlpha(153), width: 1.5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        textStyle: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.5,
        ),
      ),
    ),

    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: accentImperialGold,
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        textStyle: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.5,
        ),
      ),
    ),

    // Typography - Cinzel for headings, Inter for body, JetBrains Mono for data
    textTheme: _buildDarkTextTheme(),

    // Input Decoration - Optimized for mobile photography workflows
    inputDecorationTheme: InputDecorationTheme(
      fillColor: surfaceVariant,
      filled: true,
      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: BorderSide(color: dividerColor, width: 1.0),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: BorderSide(color: dividerColor, width: 1.0),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: BorderSide(color: accentImperialGold, width: 2.0),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: BorderSide(color: errorCrimson, width: 1.5),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: BorderSide(color: errorCrimson, width: 2.0),
      ),
      labelStyle: GoogleFonts.inter(
        color: textSecondary,
        fontSize: 16,
        fontWeight: FontWeight.w400,
      ),
      hintStyle: GoogleFonts.inter(
        color: textTertiary,
        fontSize: 16,
        fontWeight: FontWeight.w400,
      ),
      prefixIconColor: accentImperialGold,
      suffixIconColor: accentImperialGold,
    ),

    // Switch Theme
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return accentImperialGold;
        }
        return textTertiary;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return accentImperialGold.withAlpha(77);
        }
        return surfaceVariant;
      }),
    ),

    // Checkbox Theme
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return accentImperialGold;
        }
        return Colors.transparent;
      }),
      checkColor: WidgetStateProperty.all(primaryObsidian),
      side: BorderSide(color: accentImperialGold, width: 2.0),
    ),

    // Radio Theme
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return accentImperialGold;
        }
        return textTertiary;
      }),
    ),

    // Progress Indicator Theme
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: accentImperialGold,
      linearTrackColor: surfaceVariant,
      circularTrackColor: surfaceVariant,
    ),

    // Slider Theme
    sliderTheme: SliderThemeData(
      activeTrackColor: accentImperialGold,
      thumbColor: accentImperialGold,
      overlayColor: accentImperialGold.withAlpha(51),
      inactiveTrackColor: surfaceVariant,
      valueIndicatorColor: accentImperialGold,
      valueIndicatorTextStyle: GoogleFonts.jetBrainsMono(
        color: primaryObsidian,
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
    ),

    // Tab Bar Theme - For marketplace navigation
    tabBarTheme: TabBarTheme(
      labelColor: accentImperialGold,
      unselectedLabelColor: textTertiary,
      indicatorColor: accentImperialGold,
      indicatorSize: TabBarIndicatorSize.label,
      labelStyle: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.5,
      ),
      unselectedLabelStyle: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.5,
      ),
    ),

    // Tooltip Theme
    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(
        color: secondaryElevated,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: shadowColor,
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      textStyle: GoogleFonts.inter(
        color: textPrimary,
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
    ),

    // SnackBar Theme - For micro-feedback
    snackBarTheme: SnackBarThemeData(
      backgroundColor: secondaryElevated,
      contentTextStyle: GoogleFonts.inter(
        color: textPrimary,
        fontSize: 16,
        fontWeight: FontWeight.w400,
      ),
      actionTextColor: accentImperialGold,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
      elevation: 4.0,
    ),

    // Drawer Theme
    drawerTheme: DrawerThemeData(
      backgroundColor: primaryObsidian,
      elevation: 8.0,
      shadowColor: shadowColor,
    ),

    // Bottom Sheet Theme - For contextual action sheets
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: dialogBackground,
      elevation: 8.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20.0),
        ),
      ),
      shadowColor: shadowColor,
    ),

    // Dialog Theme
    dialogTheme: DialogTheme(
      backgroundColor: dialogBackground,
      elevation: 8.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
      ),
      titleTextStyle: GoogleFonts.cinzel(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: textPrimary,
      ),
      contentTextStyle: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: textSecondary,
      ),
    ),
  );

  /// Light theme (secondary theme for accessibility)
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    colorScheme: ColorScheme(
      brightness: Brightness.light,
      primary: warningDarkGold,
      onPrimary: Color(0xFFFFFFFF),
      primaryContainer: accentImperialGold,
      onPrimaryContainer: primaryObsidian,
      secondary: Color(0xFFF5F5F5),
      onSecondary: primaryObsidian,
      secondaryContainer: Color(0xFFE8E8E8),
      onSecondaryContainer: primaryObsidian,
      tertiary: successForest,
      onTertiary: Color(0xFFFFFFFF),
      tertiaryContainer: Color(0xFFE8F5E8),
      onTertiaryContainer: primaryObsidian,
      error: errorCrimson,
      onError: Color(0xFFFFFFFF),
      surface: Color(0xFFFFFFFF),
      onSurface: primaryObsidian,
      onSurfaceVariant: Color(0xFF666666),
      outline: Color(0xFFCCCCCC),
      outlineVariant: Color(0xFFE0E0E0),
      shadow: Color(0x1A000000),
      scrim: Color(0x80000000),
      inverseSurface: primaryObsidian,
      onInverseSurface: textPrimary,
      inversePrimary: accentImperialGold,
    ),
    scaffoldBackgroundColor: Color(0xFFFFFFFF),
    cardColor: Color(0xFFF8F8F8),
    dividerColor: Color(0xFFE0E0E0),
    textTheme: _buildLightTextTheme(),
    dialogTheme: DialogThemeData(backgroundColor: Color(0xFFFFFFFF)),
    // Additional light theme configurations would follow the same pattern
  );

  /// Helper method to build dark text theme with gothic typography
  static TextTheme _buildDarkTextTheme() {
    return TextTheme(
      // Display styles - Cinzel for gothic elegance
      displayLarge: GoogleFonts.cinzel(
        fontSize: 57,
        fontWeight: FontWeight.w700,
        color: textPrimary,
        letterSpacing: -0.25,
      ),
      displayMedium: GoogleFonts.cinzel(
        fontSize: 45,
        fontWeight: FontWeight.w700,
        color: textPrimary,
      ),
      displaySmall: GoogleFonts.cinzel(
        fontSize: 36,
        fontWeight: FontWeight.w600,
        color: textPrimary,
      ),

      // Headline styles - Cinzel for section headers
      headlineLarge: GoogleFonts.cinzel(
        fontSize: 32,
        fontWeight: FontWeight.w600,
        color: textPrimary,
      ),
      headlineMedium: GoogleFonts.cinzel(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        color: textPrimary,
      ),
      headlineSmall: GoogleFonts.cinzel(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: textPrimary,
      ),

      // Title styles - Cinzel for card titles and navigation
      titleLarge: GoogleFonts.cinzel(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: textPrimary,
        letterSpacing: 0.15,
      ),
      titleMedium: GoogleFonts.cinzel(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: textPrimary,
        letterSpacing: 0.15,
      ),
      titleSmall: GoogleFonts.cinzel(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: textPrimary,
        letterSpacing: 0.1,
      ),

      // Body styles - Inter for readability
      bodyLarge: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: textPrimary,
        letterSpacing: 0.5,
      ),
      bodyMedium: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: textPrimary,
        letterSpacing: 0.25,
      ),
      bodySmall: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: textSecondary,
        letterSpacing: 0.4,
      ),

      // Label styles - Inter for UI elements
      labelLarge: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: textPrimary,
        letterSpacing: 0.1,
      ),
      labelMedium: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: textSecondary,
        letterSpacing: 0.5,
      ),
      labelSmall: GoogleFonts.inter(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        color: textTertiary,
        letterSpacing: 0.5,
      ),
    );
  }

  /// Helper method to build light text theme
  static TextTheme _buildLightTextTheme() {
    return TextTheme(
      displayLarge: GoogleFonts.cinzel(
        fontSize: 57,
        fontWeight: FontWeight.w700,
        color: primaryObsidian,
        letterSpacing: -0.25,
      ),
      displayMedium: GoogleFonts.cinzel(
        fontSize: 45,
        fontWeight: FontWeight.w700,
        color: primaryObsidian,
      ),
      displaySmall: GoogleFonts.cinzel(
        fontSize: 36,
        fontWeight: FontWeight.w600,
        color: primaryObsidian,
      ),
      headlineLarge: GoogleFonts.cinzel(
        fontSize: 32,
        fontWeight: FontWeight.w600,
        color: primaryObsidian,
      ),
      headlineMedium: GoogleFonts.cinzel(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        color: primaryObsidian,
      ),
      headlineSmall: GoogleFonts.cinzel(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: primaryObsidian,
      ),
      titleLarge: GoogleFonts.cinzel(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: primaryObsidian,
        letterSpacing: 0.15,
      ),
      titleMedium: GoogleFonts.cinzel(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: primaryObsidian,
        letterSpacing: 0.15,
      ),
      titleSmall: GoogleFonts.cinzel(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: primaryObsidian,
        letterSpacing: 0.1,
      ),
      bodyLarge: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: primaryObsidian,
        letterSpacing: 0.5,
      ),
      bodyMedium: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: primaryObsidian,
        letterSpacing: 0.25,
      ),
      bodySmall: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: Color(0xFF666666),
        letterSpacing: 0.4,
      ),
      labelLarge: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: primaryObsidian,
        letterSpacing: 0.1,
      ),
      labelMedium: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: Color(0xFF666666),
        letterSpacing: 0.5,
      ),
      labelSmall: GoogleFonts.inter(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        color: Color(0xFF999999),
        letterSpacing: 0.5,
      ),
    );
  }

  /// Data text style for numerical information (prices, points, statistics)
  static TextStyle dataTextStyle({
    required double fontSize,
    required FontWeight fontWeight,
    required Color color,
  }) {
    return GoogleFonts.jetBrainsMono(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      letterSpacing: 0.5,
    );
  }

  /// Gothic accent text style for special emphasis
  static TextStyle gothicAccentStyle({
    required double fontSize,
    required FontWeight fontWeight,
    Color? color,
  }) {
    return GoogleFonts.cinzel(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color ?? accentImperialGold,
      letterSpacing: 1.0,
    );
  }
}
