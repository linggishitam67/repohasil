import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'warna_zerokan.dart';

ThemeData buatTema() {
  const skema = ColorScheme(
    brightness: Brightness.light,
    primary: WarnaZeroKan.crimsonRush,
    onPrimary: WarnaZeroKan.putih,
    secondary: WarnaZeroKan.jadePop,
    onSecondary: WarnaZeroKan.voidEmerald,
    secondaryContainer: WarnaZeroKan.mintCream,
    onSecondaryContainer: WarnaZeroKan.voidEmerald,
    tertiary: WarnaZeroKan.deepForest,
    onTertiary: WarnaZeroKan.mintCream,
    error: WarnaZeroKan.crimsonRush,
    onError: WarnaZeroKan.putih,
    surface: WarnaZeroKan.putih,
    onSurface: WarnaZeroKan.voidEmerald,
    onSurfaceVariant: WarnaZeroKan.deepForest,
    outline: WarnaZeroKan.voidEmerald,
    outlineVariant: WarnaZeroKan.jadePop,
    surfaceContainerLow: WarnaZeroKan.mintTipis,
    surfaceContainer: WarnaZeroKan.mintCream,
    surfaceContainerHigh: WarnaZeroKan.mintTebal,
  );

  const garisInk = BorderSide(color: WarnaZeroKan.voidEmerald, width: 2);

  return ThemeData(
    useMaterial3: true,
    colorScheme: skema,
    scaffoldBackgroundColor: WarnaZeroKan.putih,
    textTheme: GoogleFonts.recursiveTextTheme().apply(
      fontFamily: GoogleFonts.recursive().fontFamily,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: WarnaZeroKan.putih,
      foregroundColor: WarnaZeroKan.voidEmerald,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      shape: const Border(bottom: garisInk),
      titleTextStyle: TeksZeroKan.labelLg.copyWith(fontSize: 16),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: WarnaZeroKan.putih,
      labelStyle: TeksZeroKan.bodySm,
      hintStyle: TeksZeroKan.bodyMd.copyWith(color: WarnaZeroKan.deepForest),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: garisInk,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: garisInk,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: const BorderSide(
          color: WarnaZeroKan.voidEmerald,
          width: 3,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: const BorderSide(
          color: WarnaZeroKan.crimsonRush,
          width: 2,
        ),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: const BorderSide(
          color: WarnaZeroKan.crimsonRush,
          width: 3,
        ),
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: WarnaZeroKan.voidEmerald,
      contentTextStyle: TeksZeroKan.bodyMd.copyWith(color: WarnaZeroKan.putih),
    ),
  );
}
