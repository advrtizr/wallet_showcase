import 'package:flutter/material.dart';
import 'package:justpay/core/theme/app_text_styles.dart';

@immutable
class AppColors extends ThemeExtension<AppColors> {
  final Color background;
  final Color backgroundElevated;
  final Color surfacePrimary;
  final Color surfaceSecondary;
  final Color surfaceTertiary;
  final Color borderPrimary;
  final Color borderSecondary;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color accent;
  final Color accentHover;
  final Color accentSurface;
  final Color success;
  final Color successHover;
  final Color successSurface;
  final Color danger;
  final Color dangerSurface;
  final Color shadow;
  final Color overlay;

  const AppColors({
    required this.background,
    required this.backgroundElevated,
    required this.surfacePrimary,
    required this.surfaceSecondary,
    required this.surfaceTertiary,
    required this.borderPrimary,
    required this.borderSecondary,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.accent,
    required this.accentHover,
    required this.accentSurface,
    required this.success,
    required this.successHover,
    required this.successSurface,
    required this.danger,
    required this.dangerSurface,
    required this.shadow,
    required this.overlay,
  });

  static const AppColors dark = AppColors(
    background: Color(0xFF0E1116),
    backgroundElevated: Color(0xFF171B22),
    surfacePrimary: Color(0xFF1D222B),
    surfaceSecondary: Color(0xFF262D37),
    surfaceTertiary: Color(0xFF313946),
    borderPrimary: Color(0xFF485466),
    borderSecondary: Color(0xFF2E3744),
    textPrimary: Color(0xFFF6F1E8),
    textSecondary: Color(0xFFD0CAC1),
    textMuted: Color(0xFF979591),
    accent: Color(0xFFA89BFF),
    accentHover: Color(0xFF8C80E6),
    accentSurface: Color(0xFF2B2940),
    success: Color(0xFF69C66A),
    successHover: Color(0xFF4EA551),
    successSurface: Color(0xFF1C2D21),
    danger: Color(0xFFF56B6B),
    dangerSurface: Color(0xFF331A1E),
    shadow: Color(0xFF07090C),
    overlay: Color(0xB30B0D12),
  );

  static const AppColors light = AppColors(
    background: Color(0xFFF5F2EB),
    backgroundElevated: Color(0xFFFFFFFF),
    surfacePrimary: Color(0xFFFCFAF6),
    surfaceSecondary: Color(0xFFF0EBE1),
    surfaceTertiary: Color(0xFFE2DBCF),
    borderPrimary: Color(0xFF91897A),
    borderSecondary: Color(0xFFD7CFBF),
    textPrimary: Color(0xFF181611),
    textSecondary: Color(0xFF4A4338),
    textMuted: Color(0xFF7A7366),
    accent: Color(0xFF6456D7),
    accentHover: Color(0xFF5648C4),
    accentSurface: Color(0xFFE6E1FF),
    success: Color(0xFF2F8A49),
    successHover: Color(0xFF26713C),
    successSurface: Color(0xFFDDF2E1),
    danger: Color(0xFFC73D46),
    dangerSurface: Color(0xFFF9E0E1),
    shadow: Color(0x332D271F),
    overlay: Color(0x660E1116),
  );

  @override
  AppColors copyWith({
    Color? background,
    Color? backgroundElevated,
    Color? surfacePrimary,
    Color? surfaceSecondary,
    Color? surfaceTertiary,
    Color? borderPrimary,
    Color? borderSecondary,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? accent,
    Color? accentHover,
    Color? accentSurface,
    Color? success,
    Color? successHover,
    Color? successSurface,
    Color? danger,
    Color? dangerSurface,
    Color? shadow,
    Color? overlay,
  }) {
    return AppColors(
      background: background ?? this.background,
      backgroundElevated: backgroundElevated ?? this.backgroundElevated,
      surfacePrimary: surfacePrimary ?? this.surfacePrimary,
      surfaceSecondary: surfaceSecondary ?? this.surfaceSecondary,
      surfaceTertiary: surfaceTertiary ?? this.surfaceTertiary,
      borderPrimary: borderPrimary ?? this.borderPrimary,
      borderSecondary: borderSecondary ?? this.borderSecondary,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      accent: accent ?? this.accent,
      accentHover: accentHover ?? this.accentHover,
      accentSurface: accentSurface ?? this.accentSurface,
      success: success ?? this.success,
      successHover: successHover ?? this.successHover,
      successSurface: successSurface ?? this.successSurface,
      danger: danger ?? this.danger,
      dangerSurface: dangerSurface ?? this.dangerSurface,
      shadow: shadow ?? this.shadow,
      overlay: overlay ?? this.overlay,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) {
      return this;
    }

    return AppColors(
      background: Color.lerp(background, other.background, t)!,
      backgroundElevated:
          Color.lerp(backgroundElevated, other.backgroundElevated, t)!,
      surfacePrimary: Color.lerp(surfacePrimary, other.surfacePrimary, t)!,
      surfaceSecondary:
          Color.lerp(surfaceSecondary, other.surfaceSecondary, t)!,
      surfaceTertiary: Color.lerp(surfaceTertiary, other.surfaceTertiary, t)!,
      borderPrimary: Color.lerp(borderPrimary, other.borderPrimary, t)!,
      borderSecondary: Color.lerp(borderSecondary, other.borderSecondary, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      accentHover: Color.lerp(accentHover, other.accentHover, t)!,
      accentSurface: Color.lerp(accentSurface, other.accentSurface, t)!,
      success: Color.lerp(success, other.success, t)!,
      successHover: Color.lerp(successHover, other.successHover, t)!,
      successSurface: Color.lerp(successSurface, other.successSurface, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
      dangerSurface: Color.lerp(dangerSurface, other.dangerSurface, t)!,
      shadow: Color.lerp(shadow, other.shadow, t)!,
      overlay: Color.lerp(overlay, other.overlay, t)!,
    );
  }
}

extension AppThemeContext on BuildContext {
  AppColors get appColors => Theme.of(this).extension<AppColors>()!;
}

class AppTheme {
  static ThemeData darkTheme() => _buildTheme(
        colorScheme: ColorScheme.fromSeed(
          brightness: Brightness.dark,
          seedColor: AppColors.dark.accent,
          primary: AppColors.dark.accent,
          onPrimary: AppColors.dark.background,
          secondary: AppColors.dark.success,
          onSecondary: AppColors.dark.background,
          error: AppColors.dark.danger,
          onError: AppColors.dark.textPrimary,
          surface: AppColors.dark.surfacePrimary,
          onSurface: AppColors.dark.textPrimary,
        ),
        colors: AppColors.dark,
      );

  static ThemeData lightTheme() => _buildTheme(
        colorScheme: ColorScheme.fromSeed(
          brightness: Brightness.light,
          seedColor: AppColors.light.accent,
          primary: AppColors.light.accent,
          onPrimary: AppColors.light.backgroundElevated,
          secondary: AppColors.light.success,
          onSecondary: AppColors.light.backgroundElevated,
          error: AppColors.light.danger,
          onError: AppColors.light.backgroundElevated,
          surface: AppColors.light.surfacePrimary,
          onSurface: AppColors.light.textPrimary,
        ),
        colors: AppColors.light,
      );

  static ThemeData _buildTheme({
    required ColorScheme colorScheme,
    required AppColors colors,
  }) {
    final ThemeData base = ThemeData(
      useMaterial3: false,
      colorScheme: colorScheme,
      fontFamily: 'League Spartan',
    );

    final TextTheme textTheme = _buildTextTheme(base.textTheme, colors);

    return base.copyWith(
      extensions: <ThemeExtension<dynamic>>[colors],
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      scaffoldBackgroundColor: colors.background,
      canvasColor: colors.background,
      cardColor: colors.surfacePrimary,
      dividerColor: colors.borderSecondary,
      shadowColor: colors.shadow,
      textTheme: textTheme,
      primaryTextTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: colors.background,
        elevation: 0,
        foregroundColor: colors.textPrimary,
        titleTextStyle: textTheme.titleMedium,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colors.background,
        hintStyle: textTheme.bodyLarge?.copyWith(color: colors.textMuted),
        helperStyle: textTheme.bodySmall?.copyWith(color: colors.textMuted),
        errorStyle: textTheme.bodySmall?.copyWith(color: colors.danger),
      ),
    );
  }

  static TextTheme _buildTextTheme(TextTheme base, AppColors colors) {
    return base.copyWith(
      displayLarge: AppTextStyles.headline1.copyWith(color: colors.textPrimary),
      displayMedium:
          AppTextStyles.headline2.copyWith(color: colors.textPrimary),
      headlineMedium:
          AppTextStyles.headline3.copyWith(color: colors.textPrimary),
      headlineSmall:
          AppTextStyles.headline4.copyWith(color: colors.textPrimary),
      titleMedium: AppTextStyles.button.copyWith(color: colors.textPrimary),
      bodyLarge: AppTextStyles.body.copyWith(color: colors.textPrimary),
      bodyMedium: AppTextStyles.body.copyWith(color: colors.textPrimary),
      bodySmall: AppTextStyles.caption.copyWith(color: colors.textSecondary),
      labelLarge: AppTextStyles.smallButton.copyWith(color: colors.textPrimary),
    );
  }
}
