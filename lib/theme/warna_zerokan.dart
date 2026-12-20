import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class WarnaZeroKan {
  static const Color crimsonRush = Color(0xFFBA2D0B);
  static const Color mintCream = Color(0xFFD5F2E3);
  static const Color jadePop = Color(0xFF73BA9B);
  static const Color deepForest = Color(0xFF003E1F);
  static const Color voidEmerald = Color(0xFF01110A);
  static const Color putih = Color(0xFFFFFFFF);
  static const Color mintTipis = Color(0xFFF4FFF7);
  static const Color mintTebal = Color(0xFFCCE9DA);
}

class TeksZeroKan {
  static TextStyle get displayMobile => GoogleFonts.archivo(
    fontSize: 30,
    fontWeight: FontWeight.w900,
    fontStyle: FontStyle.italic,
    height: 34 / 30,
    letterSpacing: -0.5,
    color: WarnaZeroKan.voidEmerald,
  );

  static TextStyle get headlineMd => GoogleFonts.archivo(
    fontSize: 22,
    fontWeight: FontWeight.w800,
    fontStyle: FontStyle.italic,
    height: 26 / 22,
    letterSpacing: -0.2,
    color: WarnaZeroKan.voidEmerald,
  );

  static TextStyle get titleMd => GoogleFonts.archivo(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    height: 22 / 16,
    color: WarnaZeroKan.voidEmerald,
  );

  static TextStyle get bodyMd => GoogleFonts.recursive(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 20 / 14,
    color: WarnaZeroKan.voidEmerald,
  );

  static TextStyle get bodySm => GoogleFonts.recursive(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 18 / 12,
    letterSpacing: 0.1,
    color: WarnaZeroKan.deepForest,
  );

  static TextStyle get labelLg => GoogleFonts.archivo(
    fontSize: 14,
    fontWeight: FontWeight.w800,
    height: 18 / 14,
    letterSpacing: 0.4,
    color: WarnaZeroKan.voidEmerald,
  );

  static TextStyle get monoSm => GoogleFonts.splineSansMono(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 16 / 12,
    color: WarnaZeroKan.voidEmerald,
    fontFeatures: const [FontFeature.tabularFigures()],
  );
}
