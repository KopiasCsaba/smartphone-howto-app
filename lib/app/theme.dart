import 'package:material_ui/material_ui.dart';

/// The app's orange; filled buttons keep it in both themes.
const Color brandOrange = Color(0xFFFF9800);

ThemeData _buildTheme(Brightness brightness) {
  final bool dark = brightness == Brightness.dark;
  final ColorScheme scheme = ColorScheme.fromSeed(seedColor: brandOrange, brightness: brightness).copyWith(
    // primary is used as text colour (text/outlined/dialog buttons, tab labels): it has to reach
    // WCAG AA (4.5:1) on the surfaces, which the bright orange can't do on a light background.
    primary: dark ? const Color(0xFFFFB74D) : const Color(0xFFA84300),
    onPrimary: dark ? Colors.black : Colors.white,
    primaryContainer: brandOrange,
    onPrimaryContainer: Colors.black,
  );
  // The light theme keeps its plain white background (instruction images have white backgrounds).
  final ColorScheme finalScheme = dark ? scheme : scheme.copyWith(surface: Colors.white);

  return ThemeData(
    useMaterial3: true,
    colorScheme: finalScheme,
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: scheme.primaryContainer,
        foregroundColor: scheme.onPrimaryContainer,
      ),
    ),
  );
}

final ThemeData themeData = _buildTheme(Brightness.light);

final ThemeData darkThemeData = _buildTheme(Brightness.dark);
