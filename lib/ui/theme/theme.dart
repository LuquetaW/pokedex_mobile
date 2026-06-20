import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const screenBackground = Color(0xFF0D0D0D);
const cardBackground   = Color(0xFF1A1A2E);
const searchBarBg      = Color(0xFF16213E);
const accentRed        = Color(0xFFE3350D);
const accentYellow     = Color(0xFFFFCB05);
const accentBlue       = Color(0xFF3B4CCA);
const textPrimary      = Color(0xFFFFFFFF);
const textSecondary    = Color(0xFFB0B8C1);
const borderColor      = Color(0xFF2A2A4A);

const Map<String, Color> typeColors = {
  'normal':   Color(0xFFA8A878),
  'fire':     Color(0xFFF08030),
  'water':    Color(0xFF6890F0),
  'electric': Color(0xFFF8D030),
  'grass':    Color(0xFF78C850),
  'ice':      Color(0xFF98D8D8),
  'fighting': Color(0xFFC03028),
  'poison':   Color(0xFFA040A0),
  'ground':   Color(0xFFE0C068),
  'flying':   Color(0xFFA890F0),
  'psychic':  Color(0xFFF85888),
  'bug':      Color(0xFFA8B820),
  'rock':     Color(0xFFB8A038),
  'ghost':    Color(0xFF705898),
  'dragon':   Color(0xFF7038F8),
  'dark':     Color(0xFF705848),
  'steel':    Color(0xFFB8B8D0),
  'fairy':    Color(0xFFEE99AC),
};

Color typeColor(String type) =>
    typeColors[type.toLowerCase()] ?? const Color(0xFF68A090);

TextStyle _base({required double size, required FontWeight weight, Color color = textPrimary}) =>
    GoogleFonts.rajdhani(fontSize: size, fontWeight: weight, color: color);

final largeTitle  = _base(size: 26, weight: FontWeight.w700);
final heading1    = _base(size: 22, weight: FontWeight.w700);
final heading2    = _base(size: 18, weight: FontWeight.w600);
final body1       = _base(size: 16, weight: FontWeight.w400);
final body1Bold   = _base(size: 16, weight: FontWeight.w600);
final body2       = _base(size: 14, weight: FontWeight.w400);
final body2Bold   = _base(size: 14, weight: FontWeight.w600);
final caption     = _base(size: 12, weight: FontWeight.w400, color: textSecondary);
final captionBold = _base(size: 12, weight: FontWeight.w600);

ThemeData createTheme() {
  return ThemeData(
    scaffoldBackgroundColor: screenBackground,
    colorScheme: const ColorScheme.dark(
      primary: accentRed,
      secondary: accentYellow,
      surface: cardBackground,
    ),
    textTheme: Typography.material2021().englishLike.copyWith(
      titleLarge:     largeTitle,
      headlineLarge:  heading1,
      headlineMedium: heading2,
      bodyLarge:      body1,
      bodyMedium:     body2,
      labelLarge:     body1Bold,
      labelSmall:     caption,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: screenBackground,
      foregroundColor: textPrimary,
      elevation: 0,
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: cardBackground,
      indicatorColor: accentRed.withOpacity(0.3),
      labelTextStyle: WidgetStateTextStyle.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return captionBold.copyWith(color: accentYellow);
        }
        return caption;
      }),
      iconTheme: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return const IconThemeData(color: accentYellow);
        }
        return const IconThemeData(color: textSecondary);
      }),
    ),
  );
}
