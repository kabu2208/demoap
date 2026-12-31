import 'package:material_ui/material_ui.dart';

abstract final class AppTheme {
  static const Color white = Color(0xFFFFFFFF);
  static const Color lavender = Color(0xFFE6E1F9);
  static const Color lavenderMuted = Color(0xFFC5BBE8);
  static const Color indigo = Color(0xFF3F51B5);
  static const Color indigoDark = Color(0xFF9FA8DA);
  static const Color green = Color(0xFF2E7D32);
  static const Color greenLight = Color(0xFF81C784);

  static const ColorScheme _lightColorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: indigo,
    onPrimary: white,
    primaryContainer: lavender,
    onPrimaryContainer: Color(0xFF1A237E),
    secondary: green,
    onSecondary: white,
    secondaryContainer: Color(0xFFDCEFD8),
    onSecondaryContainer: Color(0xFF1B5E20),
    tertiary: Color(0xFF7E57C2),
    onTertiary: white,
    tertiaryContainer: Color(0xFFEDE7F6),
    onTertiaryContainer: Color(0xFF311B92),
    error: Color(0xFFBA1A1A),
    onError: white,
    errorContainer: Color(0xFFFFDAD6),
    onErrorContainer: Color(0xFF410002),
    surface: white,
    onSurface: Color(0xFF1C1B26),
    surfaceContainerLowest: white,
    surfaceContainerLow: Color(0xFFF9F8FE),
    surfaceContainer: Color(0xFFF3F1FB),
    surfaceContainerHigh: Color(0xFFECE8F7),
    surfaceContainerHighest: lavender,
    onSurfaceVariant: Color(0xFF4A485C),
    outline: Color(0xFF7A778E),
    outlineVariant: Color(0xFFCBC6DC),
    shadow: Color(0xFF000000),
    scrim: Color(0xFF000000),
    inverseSurface: Color(0xFF2F2D3C),
    onInverseSurface: Color(0xFFF4F1FA),
    inversePrimary: indigoDark,
  );

  static const ColorScheme _darkColorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: indigoDark,
    onPrimary: Color(0xFF10184A),
    primaryContainer: Color(0xFF2B3570),
    onPrimaryContainer: lavender,
    secondary: greenLight,
    onSecondary: Color(0xFF0B3A12),
    secondaryContainer: Color(0xFF1E4D24),
    onSecondaryContainer: Color(0xFFC8E6C9),
    tertiary: lavenderMuted,
    onTertiary: Color(0xFF2E1E59),
    tertiaryContainer: Color(0xFF443173),
    onTertiaryContainer: lavender,
    error: Color(0xFFFFB4AB),
    onError: Color(0xFF690005),
    errorContainer: Color(0xFF93000A),
    onErrorContainer: Color(0xFFFFDAD6),
    surface: Color(0xFF12121B),
    onSurface: Color(0xFFEDEAF6),
    surfaceContainerLowest: Color(0xFF0D0D14),
    surfaceContainerLow: Color(0xFF181824),
    surfaceContainer: Color(0xFF1E1E2D),
    surfaceContainerHigh: Color(0xFF272638),
    surfaceContainerHighest: Color(0xFF323047),
    onSurfaceVariant: Color(0xFFC7C3D9),
    outline: Color(0xFF918CA5),
    outlineVariant: Color(0xFF464359),
    shadow: Color(0xFF000000),
    scrim: Color(0xFF000000),
    inverseSurface: Color(0xFFEDEAF6),
    onInverseSurface: Color(0xFF2F2D3C),
    inversePrimary: indigo,
  );

  static ThemeData get light => _buildTheme(_lightColorScheme);

  static ThemeData get dark => _buildTheme(_darkColorScheme);

  static ThemeData _buildTheme(ColorScheme colorScheme) {
    final isLight = colorScheme.brightness == Brightness.light;
    final radius = BorderRadius.circular(20);

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor:
          isLight ? const Color(0xFFF8F7FC) : colorScheme.surface,
      appBarTheme: AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: isLight ? const Color(0xFFF8F7FC) : colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: isLight ? white : colorScheme.surfaceContainer,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(color: colorScheme.outlineVariant.withValues(alpha: 0.5)),
        ),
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
