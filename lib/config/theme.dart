import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // Primary Colors
  static const Color primaryOrange = Color(0xFFF57C00);
  static const Color primaryDark = Color(0xFF0B1F3A);
  
  // Backgrounds
  static const Color lightBackground = Color(0xFFF4F6F9);
  static const Color white = Color(0xFFFFFFFF);
  
  // Text Colors
  static const Color textDark = Color(0xFF111827);
  static const Color textSecondary = Color(0xFF6B7280);
  
  // Status Colors
  static const Color whatsappGreen = Color(0xFF25D366);
  static const Color successGreen = Color(0xFF10B981);
  static const Color errorRed = Color(0xFFEF4444);
  static const Color warningYellow = Color(0xFFFB923C);
  
  // Neutral
  static const Color neutralGray = Color(0xFFE5E7EB);
  static const Color dividerGray = Color(0xFFD1D5DB);
  
  // Aliases
  static const Color success = successGreen;
  static const Color error = errorRed;
  static const Color warning = warningYellow;
  static const Color successLight = Color(0xFFECFDF5);
  static const Color errorLight = Color(0xFFFEE2E2);
  static const Color warningLight = Color(0xFFFEF3C7);
}

enum ButtonVariant { primary, secondary }


class AppTypography {
  // Hero Text - 48-56 dp
  static TextStyle heroLarge = GoogleFonts.inter(
    fontSize: 56,
    fontWeight: FontWeight.w900,
    color: AppColors.primaryDark,
    height: 1.2,
  );

  static TextStyle heroMedium = GoogleFonts.inter(
    fontSize: 48,
    fontWeight: FontWeight.w900,
    color: AppColors.primaryDark,
    height: 1.2,
  );

  // Section Title - 28-32 dp
  static TextStyle sectionTitleLarge = GoogleFonts.inter(
    fontSize: 32,
    fontWeight: FontWeight.w700,
    color: AppColors.primaryDark,
    height: 1.3,
  );

  static TextStyle sectionTitleMedium = GoogleFonts.inter(
    fontSize: 28,
    fontWeight: FontWeight.w700,
    color: AppColors.primaryDark,
    height: 1.3,
  );

  // Heading - 24 dp
  static TextStyle heading = GoogleFonts.inter(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: AppColors.primaryDark,
    height: 1.3,
  );
  
  // Heading aliases for common usage
  static TextStyle get heading1 => heroMedium;
  static TextStyle get heading2 => sectionTitleLarge;
  static TextStyle get heading3 => heading;

  // Subheading - 20 dp
  static TextStyle subheading = GoogleFonts.inter(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.primaryDark,
    height: 1.4,
  );

  // Body Large - 16 dp
  static TextStyle bodyLarge = GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.textDark,
    height: 1.5,
  );

  // Body alias for common usage
  static TextStyle get body => bodyLarge;
  
  // Body Small
  static TextStyle bodySmall = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textDark,
    height: 1.5,
  );

  // Body Medium - 14 dp
  static TextStyle bodyMedium = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textDark,
    height: 1.5,
  );

  // Body Semibold - 14 dp
  static TextStyle bodySemibold = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.textDark,
    height: 1.5,
  );

  // Small/Label - 12-13 dp
  static TextStyle labelSmall = GoogleFonts.inter(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: AppColors.textSecondary,
    height: 1.4,
  );

  static TextStyle labelTiny = GoogleFonts.inter(
    fontSize: 11,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
    height: 1.4,
  );
}

class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 48;
}

class AppBorderRadius {
  static const double small = 8;
  static const double medium = 12;
  static const double large = 16;
  static const double xlarge = 24;
  static const double rounded = 50;
}

class AppElevation {
  static const double light = 2;
  static const double medium = 4;
  static const double high = 8;
  static const double extraHigh = 12;
}

class AppTheme {
  static ThemeData lightTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: AppColors.primaryOrange,
      scaffoldBackgroundColor: AppColors.white,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.white,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: AppTypography.heading.copyWith(
          color: AppColors.primaryDark,
        ),
        iconTheme: const IconThemeData(color: AppColors.primaryDark),
      ),
      textTheme: TextTheme(
        displayLarge: AppTypography.heroLarge,
        displayMedium: AppTypography.heroMedium,
        headlineLarge: AppTypography.sectionTitleLarge,
        headlineMedium: AppTypography.sectionTitleMedium,
        headlineSmall: AppTypography.heading,
        titleLarge: AppTypography.subheading,
        bodyLarge: AppTypography.bodyLarge,
        bodyMedium: AppTypography.bodyMedium,
        bodySmall: AppTypography.labelSmall,
      ),
      buttonTheme: const ButtonThemeData(
        minWidth: 0,
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryOrange,
          foregroundColor: AppColors.white,
          textStyle: AppTypography.bodySemibold.copyWith(
            color: AppColors.white,
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppBorderRadius.medium),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primaryOrange,
          side: const BorderSide(color: AppColors.primaryOrange, width: 2),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppBorderRadius.medium),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primaryOrange,
          textStyle: AppTypography.bodySemibold,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.lightBackground,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppBorderRadius.medium),
          borderSide: const BorderSide(color: AppColors.neutralGray),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppBorderRadius.medium),
          borderSide: const BorderSide(color: AppColors.neutralGray),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppBorderRadius.medium),
          borderSide: const BorderSide(
            color: AppColors.primaryOrange,
            width: 2,
          ),
        ),
        labelStyle: AppTypography.bodySemibold.copyWith(
          color: AppColors.textSecondary,
        ),
        hintStyle: AppTypography.bodyMedium.copyWith(
          color: AppColors.textSecondary,
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.primaryOrange,
        foregroundColor: AppColors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppBorderRadius.large),
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.white,
        selectedItemColor: AppColors.primaryOrange,
        unselectedItemColor: AppColors.textSecondary,
        elevation: 8,
      ),
      cardTheme: CardThemeData(
        color: AppColors.white,
        elevation: AppElevation.light,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppBorderRadius.large),
        ),
      ),
      dividerColor: AppColors.neutralGray,
      dialogTheme: DialogThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppBorderRadius.large),
        ),
      ),
    );
  }

  static ThemeData darkTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      primaryColor: AppColors.primaryOrange,
      scaffoldBackgroundColor: const Color(0xFF1A1A1A),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF1A1A1A),
        elevation: 0,
      ),
      textTheme: TextTheme(
        displayLarge: AppTypography.heroLarge.copyWith(
          color: AppColors.white,
        ),
        bodyLarge: AppTypography.bodyLarge.copyWith(
          color: AppColors.white,
        ),
      ),
    );
  }
}
