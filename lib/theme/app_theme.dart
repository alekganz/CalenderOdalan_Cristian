import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

/// Token warna aplikasi Pengingat Odalan Pura.
/// Mengacu pada docs/design-system-pengingat-odalan-pura.md.
abstract final class AppColors {
  // 1.1 Warna Utama & Aksen
  static const Color terracottaCoral = Color(0xFFE05A47);
  static const Color terracottaDeep = Color(0xFFAB3425);
  static const Color primary = terracottaDeep;
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color softPeach = Color(0xFFFADCD6);
  static const Color softPeachTint = Color(0xFFFDF2F0);
  static const Color onSoftPeach = Color(0xFF410100);

  // 1.2 Netral & Permukaan (Surfaces)
  static const Color warmBg = Color(0xFFEFEFEF);
  static const Color warmBgAlt = Color(0xFFF2F2F2);
  static const Color cardSurface = Color(0xFFFFFFFF);
  static const Color surfaceContainerLow = Color(0xFFF3F0EF);
  static const Color subtleBorder = Color(0xFFE5E2E1);
  static const Color charcoalNav = Color(0xFF242424);
  static const Color onCharcoalNav = Color(0xFFFFFFFF);

  // 1.3 Tipografi & Status
  static const Color onSurface = Color(0xFF222222);
  static const Color onSurfaceVariant = Color(0xFF5F5E5E);
  static const Color mutedText = Color(0xFF777777);
  static const Color outline = Color(0xFF787776);
  static const Color error = Color(0xFFBA1A1A);
  static const Color onError = Color(0xFFFFFFFF);
}

/// Konstanta BorderRadius aplikasi.
abstract final class AppRadius {
  static const BorderRadius sm = BorderRadius.all(Radius.circular(4));
  static const BorderRadius base = BorderRadius.all(Radius.circular(8));
  static const BorderRadius md = BorderRadius.all(Radius.circular(12));
  static const BorderRadius lg = BorderRadius.all(Radius.circular(16));
  static const BorderRadius card = BorderRadius.all(Radius.circular(20));
  static const BorderRadius pill = BorderRadius.all(Radius.circular(28));
  static const BorderRadius full = BorderRadius.all(Radius.circular(9999));
}

/// Konstanta spacing & padding aplikasi.
abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double section = 32;
  static const double pageMargin = 16;
  static const double bottomSafePadding = 112;
}

/// Konfigurasi tema Material 3 untuk aplikasi Pengingat Odalan Pura.
abstract final class AppTheme {
  /// Gaya teks monospace untuk angka teknis/kode khusus.
  static TextStyle get monoSm => GoogleFonts.redHatMono(
        fontSize: 12,
        height: 14 / 12,
        fontWeight: FontWeight.w500,
        letterSpacing: 0,
        color: AppColors.onSurface,
        fontFeatures: const [FontFeature.tabularFigures()],
      );

  static ThemeData get lightTheme {
    const colorScheme = ColorScheme.light(
      primary: AppColors.terracottaDeep,
      onPrimary: AppColors.onPrimary,
      primaryContainer: AppColors.softPeach,
      onPrimaryContainer: AppColors.onSoftPeach,
      secondary: AppColors.terracottaCoral,
      onSecondary: AppColors.onPrimary,
      secondaryContainer: AppColors.softPeachTint,
      onSecondaryContainer: AppColors.onSoftPeach,
      surface: AppColors.warmBg,
      onSurface: AppColors.onSurface,
      onSurfaceVariant: AppColors.onSurfaceVariant,
      surfaceContainerLowest: AppColors.cardSurface,
      surfaceContainerLow: AppColors.surfaceContainerLow,
      surfaceContainer: AppColors.subtleBorder,
      outline: AppColors.outline,
      outlineVariant: AppColors.subtleBorder,
      error: AppColors.error,
      onError: AppColors.onError,
    );

    final textTheme = TextTheme(
      headlineLarge: GoogleFonts.alata(
        fontSize: 28,
        height: 34 / 28,
        fontWeight: FontWeight.w400,
        letterSpacing: -0.3,
        color: AppColors.onSurface,
      ),
      headlineMedium: GoogleFonts.alata(
        fontSize: 24,
        height: 30 / 24,
        fontWeight: FontWeight.w400,
        letterSpacing: -0.2,
        color: AppColors.onSurface,
      ),
      headlineSmall: GoogleFonts.alata(
        fontSize: 20,
        height: 26 / 20,
        fontWeight: FontWeight.w400,
        letterSpacing: -0.1,
        color: AppColors.onSurface,
      ),
      titleMedium: GoogleFonts.instrumentSans(
        fontSize: 16,
        height: 22 / 16,
        fontWeight: FontWeight.w600,
        letterSpacing: 0,
        color: AppColors.onSurface,
      ),
      titleSmall: GoogleFonts.instrumentSans(
        fontSize: 14,
        height: 20 / 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 0,
        color: AppColors.onSurface,
      ),
      bodyMedium: GoogleFonts.instrumentSans(
        fontSize: 14,
        height: 20 / 14,
        fontWeight: FontWeight.w400,
        letterSpacing: 0,
        color: AppColors.onSurface,
      ),
      bodySmall: GoogleFonts.instrumentSans(
        fontSize: 12,
        height: 16 / 12,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.1,
        color: AppColors.onSurfaceVariant,
      ),
      labelLarge: GoogleFonts.instrumentSans(
        fontSize: 14,
        height: 18 / 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.1,
        color: AppColors.onSurface,
      ),
      labelMedium: GoogleFonts.instrumentSans(
        fontSize: 12,
        height: 16 / 12,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.2,
        color: AppColors.onSurfaceVariant,
      ),
      labelSmall: GoogleFonts.instrumentSans(
        fontSize: 12,
        height: 12 / 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
        color: AppColors.onSoftPeach,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.warmBg,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.warmBg,
        foregroundColor: AppColors.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: textTheme.headlineMedium,
      ),
      cardTheme: const CardThemeData(
        color: AppColors.cardSurface,
        elevation: 0,
        margin: EdgeInsets.zero,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.card,
          side: BorderSide(color: AppColors.subtleBorder),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.cardSurface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        hintStyle: textTheme.bodyMedium?.copyWith(color: AppColors.mutedText),
        labelStyle: textTheme.bodyMedium?.copyWith(
          color: AppColors.onSurfaceVariant,
        ),
        errorStyle: textTheme.bodySmall?.copyWith(color: AppColors.error),
        border: const OutlineInputBorder(
          borderRadius: AppRadius.md,
          borderSide: BorderSide(color: AppColors.subtleBorder),
        ),
        enabledBorder: const OutlineInputBorder(
          borderRadius: AppRadius.md,
          borderSide: BorderSide(color: AppColors.subtleBorder),
        ),
        focusedBorder: const OutlineInputBorder(
          borderRadius: AppRadius.md,
          borderSide: BorderSide(color: AppColors.terracottaCoral, width: 1.5),
        ),
        errorBorder: const OutlineInputBorder(
          borderRadius: AppRadius.md,
          borderSide: BorderSide(color: AppColors.error),
        ),
        focusedErrorBorder: const OutlineInputBorder(
          borderRadius: AppRadius.md,
          borderSide: BorderSide(color: AppColors.error, width: 1.5),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: AppColors.terracottaCoral,
          foregroundColor: AppColors.onPrimary,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.xl,
            vertical: AppSpacing.md,
          ),
          shape: const RoundedRectangleBorder(borderRadius: AppRadius.md),
          textStyle: textTheme.labelLarge,
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.subtleBorder,
        thickness: 1,
        space: 1,
      ),
    );
  }
}
