// ============================================================
// Anglr Design System — Flutter theme
// Auto-generated from the design-system tokens.
//
// Fonts: this uses the `google_fonts` package for Plus Jakarta
// Sans (UI) and Geist Mono (numerics). Add to pubspec.yaml:
//
//   dependencies:
//     google_fonts: ^6.2.1
//
// Then: `theme: anglrTheme` on your MaterialApp.
// ============================================================

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Raw palette — the base ramps. Prefer the semantic getters in
/// [AnglrColors] for product code; reach for these only when a
/// semantic alias doesn't exist.
class AnglrPalette {
  // Absolutes
  static const black = Color(0xFF050D12); // near-black, faintly blue
  static const white = Color(0xFFFFFFFF);

  // Slate — cool blue-gray neutrals (text / surfaces / borders)
  static const slate950 = Color(0xFF0A1A24);
  static const slate900 = Color(0xFF102330);
  static const slate800 = Color(0xFF1C3340);
  static const slate700 = Color(0xFF314A5B);
  static const slate600 = Color(0xFF4C6675);
  static const slate500 = Color(0xFF5D7886);
  static const slate400 = Color(0xFF8BA0AC);
  static const slate300 = Color(0xFFB6C5CE);
  static const slate200 = Color(0xFFD6E0E6);
  static const slate100 = Color(0xFFE9EFF3);
  static const slate50 = Color(0xFFF4F8FA);

  // Ocean blue — PRIMARY brand (deep water)
  static const ocean900 = Color(0xFF06283B);
  static const ocean800 = Color(0xFF093A54);
  static const ocean700 = Color(0xFF0C4A68); // primary action
  static const ocean600 = Color(0xFF14688C);
  static const ocean500 = Color(0xFF2480A6);
  static const ocean400 = Color(0xFF4F9DBF);
  static const ocean300 = Color(0xFF8CC0D6);
  static const ocean200 = Color(0xFFC0DDE9);
  static const ocean100 = Color(0xFFE4F0F5);

  // Teal — natural freshwater / coastal accent
  static const teal700 = Color(0xFF0F5C57);
  static const teal600 = Color(0xFF157A70);
  static const teal500 = Color(0xFF2A9D8F);
  static const teal400 = Color(0xFF5CB6AB);
  static const teal300 = Color(0xFF92CFC6);
  static const teal200 = Color(0xFFC2E4DF);
  static const teal100 = Color(0xFFE7F4F1);

  // Nature green — highlights & important confirmations
  static const green700 = Color(0xFF2F6B3F);
  static const green600 = Color(0xFF3F8552);
  static const green500 = Color(0xFF5AA06C);
  static const green400 = Color(0xFF82BB90);
  static const green200 = Color(0xFFC4DDCA);
  static const green100 = Color(0xFFECF4EE);

  // Amber — muted brass for rankings
  static const amber600 = Color(0xFFA8761A);
  static const amber500 = Color(0xFFCF9A3C);
  static const amber200 = Color(0xFFEDDCAF);
  static const amber100 = Color(0xFFF6EED9);

  // Coral — muted danger
  static const coral600 = Color(0xFFB23A2C);
  static const coral500 = Color(0xFFCC4636);
  static const coral100 = Color(0xFFF6E7E4);
}

/// Semantic color aliases — use these in product code.
class AnglrColors {
  // Surfaces
  static const surfacePage = AnglrPalette.slate50;
  static const surfaceCard = AnglrPalette.white;
  static const surfaceSunken = AnglrPalette.slate100;
  static const surfaceInverse = AnglrPalette.slate950;
  static const surfaceScrim = Color(0x8F0A1A24); // rgba(10,26,36,0.56)

  // Text
  static const textPrimary = AnglrPalette.slate950;
  static const textSecondary = AnglrPalette.slate600;
  static const textTertiary = AnglrPalette.slate500;
  static const textDisabled = AnglrPalette.slate400;
  static const textInverse = AnglrPalette.white;
  static const textLink = AnglrPalette.ocean600;

  // Borders
  static const borderSubtle = AnglrPalette.slate100;
  static const borderDefault = AnglrPalette.slate200;
  static const borderStrong = AnglrPalette.slate300;
  static const borderFocus = AnglrPalette.ocean700;

  // Ocean tints — for highlights and indicators
  static const ocean100 = AnglrPalette.ocean100;

  // Actions — PRIMARY is deep ocean blue
  static const primary = AnglrPalette.ocean700;
  static const primaryHover = AnglrPalette.ocean800;
  static const onPrimary = AnglrPalette.white;
  static const secondary = AnglrPalette.slate100;
  static const secondaryHover = AnglrPalette.slate200;
  static const onSecondary = AnglrPalette.slate950;

  // Accent / status
  static const accent = AnglrPalette.teal500;
  static const accentStrong = AnglrPalette.teal700;
  static const accentSoft = AnglrPalette.teal100;
  static const success = AnglrPalette.green600;
  static const successStrong = AnglrPalette.green700;
  static const successSoft = AnglrPalette.green100;
  static const warning = AnglrPalette.amber500;
  static const warningSoft = AnglrPalette.amber100;
  static const rank = AnglrPalette.amber500;
  static const rankStrong = AnglrPalette.amber600;
  static const rankSoft = AnglrPalette.amber100;
  static const danger = AnglrPalette.coral600;
  static const dangerSoft = AnglrPalette.coral100;
}

/// Spacing scale — 4px base grid.
class AnglrSpacing {
  static const double s1 = 4;
  static const double s2 = 8;
  static const double s3 = 12;
  static const double s4 = 16;
  static const double s5 = 20;
  static const double s6 = 24;
  static const double s8 = 32;
  static const double s10 = 40;
  static const double s12 = 48;
  static const double s16 = 64;

  /// Screen edge padding.
  static const double gutter = 20;
}

/// Corner radii.
class AnglrRadii {
  static const xs = Radius.circular(4);
  static const sm = Radius.circular(8);
  static const md = Radius.circular(12);
  static const lg = Radius.circular(16);
  static const xl = Radius.circular(24);
  static const pill = Radius.circular(999);

  static const xsB = BorderRadius.all(xs);
  static const smB = BorderRadius.all(sm);
  static const mdB = BorderRadius.all(md);
  static const lgB = BorderRadius.all(lg);
  static const xlB = BorderRadius.all(xl);
  static const pillB = BorderRadius.all(pill);
}

/// Soft, neutral, low-spread elevation (matches the web shadow tokens).
class AnglrShadows {
  static const xs = [
    BoxShadow(color: Color(0x0F050D12), blurRadius: 2, offset: Offset(0, 1)),
  ];
  static const sm = [
    BoxShadow(color: Color(0x14050D12), blurRadius: 6, offset: Offset(0, 2)),
  ];
  static const md = [
    BoxShadow(color: Color(0x1A050D12), blurRadius: 16, offset: Offset(0, 6)),
  ];
  static const lg = [
    BoxShadow(color: Color(0x24050D12), blurRadius: 32, offset: Offset(0, 12)),
  ];
}

/// Type ramp. Sans = Plus Jakarta Sans; Mono = Geist Mono (for any number).
class AnglrText {
  static TextStyle _sans(double size, FontWeight w, {double tracking = 0}) =>
      GoogleFonts.plusJakartaSans(
        fontSize: size,
        fontWeight: w,
        letterSpacing: tracking,
        color: AnglrColors.textPrimary,
      );

  /// Use for any numeric value — weights, points, coordinates, ranks.
  static TextStyle mono(double size, {FontWeight w = FontWeight.w600}) =>
      GoogleFonts.robotoMono(
        fontSize: size,
        fontWeight: w,
        letterSpacing: -0.3,
        color: AnglrColors.textPrimary,
      );

  static TextStyle get display => _sans(40, FontWeight.w800, tracking: -0.8);
  static TextStyle get title => _sans(28, FontWeight.w700, tracking: -0.6);
  static TextStyle get heading => _sans(22, FontWeight.w700, tracking: -0.4);
  static TextStyle get subhead => _sans(18, FontWeight.w600, tracking: -0.2);
  static TextStyle get body => _sans(16, FontWeight.w500, tracking: -0.1);
  static TextStyle get callout => _sans(15, FontWeight.w500);
  static TextStyle get footnote =>
      _sans(13, FontWeight.w500).copyWith(color: AnglrColors.textSecondary);
  static TextStyle get caption => _sans(11, FontWeight.w600, tracking: 0.9)
      .copyWith(color: AnglrColors.textTertiary);
}

/// The assembled MaterialApp theme.
final ThemeData anglrTheme = ThemeData(
  useMaterial3: true,
  scaffoldBackgroundColor: AnglrColors.surfacePage,
  colorScheme: ColorScheme.fromSeed(
    seedColor: AnglrColors.primary,
    brightness: Brightness.light,
    primary: AnglrColors.primary,
    onPrimary: AnglrColors.onPrimary,
    secondary: AnglrColors.accent,
    surface: AnglrColors.surfaceCard,
    onSurface: AnglrColors.textPrimary,
    error: AnglrColors.danger,
  ),
  textTheme: TextTheme(
    displayLarge: AnglrText.display,
    titleLarge: AnglrText.title,
    headlineSmall: AnglrText.heading,
    titleMedium: AnglrText.subhead,
    bodyLarge: AnglrText.body,
    bodyMedium: AnglrText.callout,
    bodySmall: AnglrText.footnote,
    labelSmall: AnglrText.caption,
  ),
  // Primary action — deep ocean pill.
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AnglrColors.primary,
      foregroundColor: AnglrColors.onPrimary,
      minimumSize: const Size(0, 48),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      elevation: 0,
      textStyle: GoogleFonts.plusJakartaSans(
          fontSize: 16, fontWeight: FontWeight.w600, letterSpacing: -0.1),
      shape: const RoundedRectangleBorder(borderRadius: AnglrRadii.pillB),
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: AnglrColors.surfaceSunken,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    border: const OutlineInputBorder(
      borderRadius: AnglrRadii.mdB,
      borderSide: BorderSide.none,
    ),
    focusedBorder: const OutlineInputBorder(
      borderRadius: AnglrRadii.mdB,
      borderSide: BorderSide(color: AnglrColors.borderFocus, width: 1.5),
    ),
  ),
  cardTheme: CardThemeData(
    color: AnglrColors.surfaceCard,
    elevation: 0,
    shape: const RoundedRectangleBorder(borderRadius: AnglrRadii.lgB),
    margin: EdgeInsets.zero,
  ),
  switchTheme: SwitchThemeData(
    thumbColor: const WidgetStatePropertyAll(AnglrPalette.white),
    trackColor: WidgetStateProperty.resolveWith((states) =>
        states.contains(WidgetState.selected)
            ? AnglrColors.primary
            : AnglrPalette.slate300),
  ),
);
