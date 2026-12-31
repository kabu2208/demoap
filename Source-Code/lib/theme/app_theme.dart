import 'package:material_ui/material_ui.dart';

abstract final class AppTheme {
  static const Color white = Color(0xFFFFFFFF);
  static const Color lavender = Color(0xFFEAE4FB);
  static const Color lavenderMuted = Color(0xFFC4B5FD);
  static const Color indigo = Color(0xFF3949AB);
  static const Color indigoDark = Color(0xFFA5B4FC);
  static const Color green = Color(0xFF2E7D32);
  static const Color greenLight = Color(0xFF6EE7B7);

  static const ColorScheme _lightColorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: indigo,
    onPrimary: white,
    primaryContainer: lavender,
    onPrimaryContainer: Color(0xFF1E2563),
    secondary: green,
    onSecondary: white,
    secondaryContainer: Color(0xFFD8F3DC),
    onSecondaryContainer: Color(0xFF1B5E20),
    tertiary: Color(0xFF7C3AED),
    onTertiary: white,
    tertiaryContainer: Color(0xFFEDE9FE),
    onTertiaryContainer: Color(0xFF3B0764),
    error: Color(0xFFBA1A1A),
    onError: white,
    errorContainer: Color(0xFFFFDAD6),
    onErrorContainer: Color(0xFF410002),
    surface: white,
    onSurface: Color(0xFF181826),
    surfaceContainerLowest: white,
    surfaceContainerLow: Color(0xFFF6F4FD),
    surfaceContainer: Color(0xFFF0ECFA),
    surfaceContainerHigh: Color(0xFFE7E1F6),
    surfaceContainerHighest: lavender,
    onSurfaceVariant: Color(0xFF4B4961),
    outline: Color(0xFF7A7791),
    outlineVariant: Color(0xFFD2CCE5),
    shadow: Color(0xFF000000),
    scrim: Color(0xFF000000),
    inverseSurface: Color(0xFF2B2A3C),
    onInverseSurface: Color(0xFFF4F1FA),
    inversePrimary: indigoDark,
  );

  static const ColorScheme _darkColorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: indigoDark,
    onPrimary: Color(0xFF0F1642),
    primaryContainer: Color(0xFF2A3168),
    onPrimaryContainer: Color(0xFFE0E7FF),
    secondary: greenLight,
    onSecondary: Color(0xFF063A28),
    secondaryContainer: Color(0xFF144D3A),
    onSecondaryContainer: Color(0xFFD1FAE5),
    tertiary: lavenderMuted,
    onTertiary: Color(0xFF2E1065),
    tertiaryContainer: Color(0xFF4C1D95),
    onTertiaryContainer: Color(0xFFEDE9FE),
    error: Color(0xFFFFB4AB),
    onError: Color(0xFF690005),
    errorContainer: Color(0xFF93000A),
    onErrorContainer: Color(0xFFFFDAD6),
    surface: Color(0xFF0E1020),
    onSurface: Color(0xFFEEEDF7),
    surfaceContainerLowest: Color(0xFF090B16),
    surfaceContainerLow: Color(0xFF15182C),
    surfaceContainer: Color(0xFF1A1D33),
    surfaceContainerHigh: Color(0xFF232742),
    surfaceContainerHighest: Color(0xFF2E3354),
    onSurfaceVariant: Color(0xFFC2C4DA),
    outline: Color(0xFF8B8EA8),
    outlineVariant: Color(0xFF393E5C),
    shadow: Color(0xFF000000),
    scrim: Color(0xFF000000),
    inverseSurface: Color(0xFFEEEDF7),
    onInverseSurface: Color(0xFF1E2033),
    inversePrimary: indigo,
  );

  static ThemeData get light => _buildTheme(_lightColorScheme);

  static ThemeData get dark => _buildTheme(_darkColorScheme);

  static ThemeData _buildTheme(ColorScheme colorScheme) {
    final isLight = colorScheme.brightness == Brightness.light;
    final radius = BorderRadius.circular(20);
    final scaffoldBg = isLight ? const Color(0xFFF4F1FC) : colorScheme.surface;

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: scaffoldBg,
      appBarTheme: AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: scaffoldBg,
        foregroundColor: colorScheme.onSurface,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: isLight ? white : colorScheme.surfaceContainer,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(
            color: colorScheme.outlineVariant.withValues(alpha: isLight ? 0.55 : 0.7),
          ),
        ),
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        side: BorderSide(color: colorScheme.outlineVariant),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      navigationBarTheme: NavigationBarThemeData(
        elevation: 0,
        backgroundColor: isLight ? white : colorScheme.surfaceContainerLow,
        indicatorColor: colorScheme.primaryContainer,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? colorScheme.primary : colorScheme.onSurfaceVariant,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected
                ? colorScheme.onPrimaryContainer
                : colorScheme.onSurfaceVariant,
          );
        }),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          side: BorderSide(color: colorScheme.outlineVariant),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isLight ? colorScheme.surfaceContainerLow : colorScheme.surfaceContainer,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: colorScheme.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: colorScheme.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: colorScheme.primary, width: 1.5),
        ),
      ),
    );
  }
}
