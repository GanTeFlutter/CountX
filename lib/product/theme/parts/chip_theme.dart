part of '../theme.dart';

ChipThemeData _buildChipTheme(ColorScheme cs) => ChipThemeData(
      selectedColor: cs.primaryContainer,
      backgroundColor: cs.surfaceContainerLow,
      checkmarkColor: cs.onPrimaryContainer,
      labelStyle: TextStyle(color: cs.onSurface),
      secondaryLabelStyle: TextStyle(
        color: cs.onPrimaryContainer,
        fontWeight: FontWeight.w600,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      side: WidgetStateBorderSide.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return BorderSide(color: cs.primary);
        }
        return BorderSide(color: cs.outlineVariant);
      }),
    );
