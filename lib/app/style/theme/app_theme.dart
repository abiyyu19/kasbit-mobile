import 'package:kasbit/app/style/color/color_palette.dart';
import 'package:kasbit/app/style/radius/app_corner_radius.dart';
import 'package:kasbit/app/style/spacing/app_spacing.dart';
import 'package:kasbit/app/style/text/app_text_theme.dart';
import 'package:material_ui/material_ui.dart';

class AppTheme {
  new _();

  static ThemeData get light => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: ColorPalette.brand60,
      primary: ColorPalette.brand60,
      onPrimary: ColorPalette.white,
      secondary: ColorPalette.brand40,
      surface: ColorPalette.white,
      onSurface: ColorPalette.grey100,
      error: ColorPalette.red60,
      onError: ColorPalette.white,
    ),
    scaffoldBackgroundColor: ColorPalette.white,
    appBarTheme: AppBarTheme(
      backgroundColor: ColorPalette.white,
      foregroundColor: ColorPalette.grey100,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: AppTextTheme.light.headlineMedium,
    ),
    cardTheme: const CardThemeData(
      color: ColorPalette.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(AppCornerRadius.ml),
        side: BorderSide(color: ColorPalette.grey20),
      ),
      margin: EdgeInsets.zero,
    ),
    dividerTheme: const DividerThemeData(
      color: ColorPalette.grey20,
      thickness: 1,
      space: 1,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: ColorPalette.grey10,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.space4,
        vertical: AppSpacing.space3,
      ),
      border: const OutlineInputBorder(
        borderRadius: BorderRadius.all(AppCornerRadius.md),
        borderSide: BorderSide(color: ColorPalette.grey20),
      ),
      enabledBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(AppCornerRadius.md),
        borderSide: BorderSide(color: ColorPalette.grey20),
      ),
      focusedBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(AppCornerRadius.md),
        borderSide: BorderSide(color: ColorPalette.brand60, width: 1.5),
      ),
      errorBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(AppCornerRadius.md),
        borderSide: BorderSide(color: ColorPalette.red60),
      ),
      hintStyle: AppTextTheme.light.bodyMedium.copyWith(
        color: ColorPalette.grey50,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: ColorPalette.brand60,
        foregroundColor: ColorPalette.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.space4,
          vertical: AppSpacing.space3,
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(AppCornerRadius.md),
        ),
        textStyle: AppTextTheme.light.labelLarge,
      ),
    ),
    extensions: const [AppTextTheme.light],
  );
}
