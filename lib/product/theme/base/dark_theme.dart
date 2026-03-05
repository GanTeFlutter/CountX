part of '../theme.dart';

ThemeData _buildDarkTheme(ColorScheme cs) => ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: cs,
      textTheme: _textTheme.apply(
        bodyColor: cs.onSurface,
        displayColor: cs.onSurface,
      ),
      scaffoldBackgroundColor: Colors.transparent,
      appBarTheme: _appBarTheme,
      cardTheme: _darkCardTheme,
      inputDecorationTheme: _buildInputDecorationTheme(cs, Brightness.dark),
      elevatedButtonTheme: _buildElevatedButtonTheme(cs),
      filledButtonTheme: _buildFilledButtonTheme(cs),
      outlinedButtonTheme: _buildOutlinedButtonTheme(cs),
      chipTheme: _buildChipTheme(cs),
      sliderTheme: _buildSliderTheme(cs),
      dialogTheme: _dialogTheme,
      extensions: const [AppThemeColors.dark],
    );
