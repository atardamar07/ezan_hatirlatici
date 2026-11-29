import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// "Avlu" paleti: gündüz kireç taşı, kiremit, zeytin ve İznik turkuazı; gece lacivert ve altın
class Avlu {
  static const stone = Color(0xFFEFE6D6);
  static const stoneDeep = Color(0xFFE4D3B6);
  static const paper = Color(0xFFFBF5EA);
  static const line = Color(0xFFDCCBB0);
  static const lineDeep = Color(0xFFB89A72);
  static const ink = Color(0xFF3D2F24);
  static const terracotta = Color(0xFFB5543A);
  static const olive = Color(0xFF6B7A4B);
  static const iznik = Color(0xFF2F8C8A);

  static const night = Color(0xFF1B2236);
  static const nightCard = Color(0xFF252E48);
  static const nightLine = Color(0xFF3A4462);
  static const gold = Color(0xFFD9B26A);
  static const moonlight = Color(0xFFEFE3C8);

  static const display = 'Fraunces';

  /// Fraunces değişken yazı tipi; kalınlık fontWeight ile değil eksenle verilir
  static List<FontVariation> weight(double wght) =>
      [FontVariation('wght', wght), const FontVariation('opsz', 72)];
}

class AppTheme {
  static ThemeData get lightTheme => _build(Brightness.light);

  static ThemeData get darkTheme => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final dark = brightness == Brightness.dark;
    final background = dark ? Avlu.night : Avlu.stone;
    final card = dark ? Avlu.nightCard : Avlu.paper;
    final ink = dark ? Avlu.moonlight : Avlu.ink;
    final accent = dark ? Avlu.gold : Avlu.terracotta;
    final line = dark ? Avlu.nightLine : Avlu.line;

    final scheme = ColorScheme.fromSeed(seedColor: Avlu.terracotta, brightness: brightness).copyWith(
      primary: accent,
      onPrimary: dark ? Avlu.night : Avlu.paper,
      primaryContainer: dark ? const Color(0xFF433C32) : const Color(0xFFF2DCCF),
      onPrimaryContainer: dark ? Avlu.gold : const Color(0xFF6E2A18),
      secondary: dark ? const Color(0xFFA9B78A) : Avlu.olive,
      tertiary: dark ? const Color(0xFF7CC4C1) : Avlu.iznik,
      surface: background,
      onSurface: ink,
      onSurfaceVariant: ink.withValues(alpha: 0.7),
      surfaceContainerLowest: card,
      surfaceContainerLow: background,
      surfaceContainer: card,
      surfaceContainerHigh: card,
      surfaceContainerHighest: dark ? Avlu.nightLine : Avlu.stoneDeep,
      outline: dark ? Avlu.gold.withValues(alpha: 0.5) : Avlu.lineDeep,
      outlineVariant: line,
    );

    TextStyle display(double size, double wght) => TextStyle(
          fontFamily: Avlu.display,
          fontSize: size,
          fontVariations: Avlu.weight(wght),
          color: ink,
        );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      fontFamily: 'SourceSans3',
      scaffoldBackgroundColor: background,
      cardTheme: CardThemeData(
        color: card,
        elevation: 0,
        clipBehavior: Clip.antiAlias,
        // Üstü kemer gibi yuvarlak, altı taşa oturur gibi düz
        shape: RoundedRectangleBorder(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(18), bottom: Radius.circular(6)),
          side: BorderSide(color: line),
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: display(24, 500),
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: dark ? Brightness.light : Brightness.dark,
          statusBarBrightness: brightness,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: background,
        surfaceTintColor: Colors.transparent,
        indicatorColor: Colors.transparent,
        height: 68,
        labelTextStyle: WidgetStateProperty.resolveWith((states) => TextStyle(
              fontFamily: 'SourceSans3',
              fontSize: 12,
              fontWeight: states.contains(WidgetState.selected) ? FontWeight.w600 : FontWeight.w400,
              color: states.contains(WidgetState.selected) ? accent : ink.withValues(alpha: 0.6),
            )),
      ),
      bottomSheetTheme: const BottomSheetThemeData(backgroundColor: Colors.transparent, elevation: 0),
      dividerTheme: DividerThemeData(color: line),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: card,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: line)),
        enabledBorder:
            OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: line)),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
      textTheme: TextTheme(
        displayLarge: display(56, 300),
        displayMedium: display(44, 300),
        displaySmall: display(36, 350),
        headlineLarge: display(32, 400),
        headlineMedium: display(28, 450),
        headlineSmall: display(24, 500),
        titleLarge: const TextStyle(fontWeight: FontWeight.w600),
        titleMedium: const TextStyle(fontWeight: FontWeight.w600),
        labelLarge: const TextStyle(fontWeight: FontWeight.w600),
      ),
      visualDensity: VisualDensity.adaptivePlatformDensity,
    );
  }
}
