import 'package:kasbit/app/style/color/color_palette.dart';
import 'package:kasbit/app/style/text/app_font_size.dart';
import 'package:material_ui/material_ui.dart';

class AppTextTheme extends ThemeExtension<AppTextTheme> {
  const new({
    required this.displayLarge,
    required this.displayMedium,
    required this.headlineLarge,
    required this.headlineMedium,
    required this.titleLarge,
    required this.titleMedium,
    required this.titleSmall,
    required this.bodyLarge,
    required this.bodyMedium,
    required this.bodySmall,
    required this.labelLarge,
    required this.labelMedium,
    required this.labelSmall,
    required this.amountLarge,
    required this.amountMedium,
    required this.amountSmall,
    required this.numberMedium,
    required this.numberSmall,
  });

  final TextStyle displayLarge;
  final TextStyle displayMedium;
  final TextStyle headlineLarge;
  final TextStyle headlineMedium;
  final TextStyle titleLarge;
  final TextStyle titleMedium;
  final TextStyle titleSmall;
  final TextStyle bodyLarge;
  final TextStyle bodyMedium;
  final TextStyle bodySmall;
  final TextStyle labelLarge;
  final TextStyle labelMedium;
  final TextStyle labelSmall;
  final TextStyle amountLarge;
  final TextStyle amountMedium;
  final TextStyle amountSmall;
  final TextStyle numberMedium;
  final TextStyle numberSmall;

  static const AppTextTheme light = AppTextTheme(
    displayLarge: TextStyle(
      fontSize: AppFontSize.xl3,
      fontWeight: FontWeight.w700,
      color: ColorPalette.grey100,
      height: 1.2,
    ),
    displayMedium: TextStyle(
      fontSize: AppFontSize.xl2,
      fontWeight: FontWeight.w700,
      color: ColorPalette.grey100,
      height: 1.2,
    ),
    headlineLarge: TextStyle(
      fontSize: AppFontSize.xl,
      fontWeight: FontWeight.w700,
      color: ColorPalette.grey100,
      height: 1.25,
    ),
    headlineMedium: TextStyle(
      fontSize: AppFontSize.lg,
      fontWeight: FontWeight.w600,
      color: ColorPalette.grey100,
      height: 1.3,
    ),
    titleLarge: TextStyle(
      fontSize: AppFontSize.md,
      fontWeight: FontWeight.w600,
      color: ColorPalette.grey100,
      height: 1.35,
    ),
    titleMedium: TextStyle(
      fontSize: AppFontSize.sm,
      fontWeight: FontWeight.w600,
      color: ColorPalette.grey90,
      height: 1.4,
    ),
    titleSmall: TextStyle(
      fontSize: AppFontSize.xs,
      fontWeight: FontWeight.w600,
      color: ColorPalette.grey90,
      height: 1.4,
    ),
    bodyLarge: TextStyle(
      fontSize: AppFontSize.md,
      fontWeight: FontWeight.w400,
      color: ColorPalette.grey80,
      height: 1.5,
    ),
    bodyMedium: TextStyle(
      fontSize: AppFontSize.sm,
      fontWeight: FontWeight.w400,
      color: ColorPalette.grey80,
      height: 1.5,
    ),
    bodySmall: TextStyle(
      fontSize: AppFontSize.xs,
      fontWeight: FontWeight.w400,
      color: ColorPalette.grey60,
      height: 1.4,
    ),
    labelLarge: TextStyle(
      fontSize: AppFontSize.sm,
      fontWeight: FontWeight.w500,
      color: ColorPalette.grey90,
      height: 1.3,
    ),
    labelMedium: TextStyle(
      fontSize: AppFontSize.xs,
      fontWeight: FontWeight.w500,
      color: ColorPalette.grey70,
      height: 1.3,
    ),
    labelSmall: TextStyle(
      fontSize: AppFontSize.xs,
      fontWeight: FontWeight.w400,
      color: ColorPalette.grey50,
      height: 1.3,
    ),
    amountLarge: TextStyle(
      fontSize: AppFontSize.xl2,
      fontWeight: FontWeight.w700,
      color: ColorPalette.grey100,
      height: 1.2,
      fontFeatures: [FontFeature.tabularFigures()],
    ),
    amountMedium: TextStyle(
      fontSize: AppFontSize.xl,
      fontWeight: FontWeight.w700,
      color: ColorPalette.grey100,
      height: 1.25,
      fontFeatures: [FontFeature.tabularFigures()],
    ),
    amountSmall: TextStyle(
      fontSize: AppFontSize.md,
      fontWeight: FontWeight.w600,
      color: ColorPalette.grey100,
      height: 1.35,
      fontFeatures: [FontFeature.tabularFigures()],
    ),
    numberMedium: TextStyle(
      fontSize: AppFontSize.sm,
      fontWeight: FontWeight.w500,
      color: ColorPalette.grey90,
      height: 1.4,
      fontFeatures: [FontFeature.tabularFigures()],
    ),
    numberSmall: TextStyle(
      fontSize: AppFontSize.xs,
      fontWeight: FontWeight.w500,
      color: ColorPalette.grey70,
      height: 1.4,
      fontFeatures: [FontFeature.tabularFigures()],
    ),
  );

  @override
  AppTextTheme copyWith({
    TextStyle? displayLarge,
    TextStyle? displayMedium,
    TextStyle? headlineLarge,
    TextStyle? headlineMedium,
    TextStyle? titleLarge,
    TextStyle? titleMedium,
    TextStyle? titleSmall,
    TextStyle? bodyLarge,
    TextStyle? bodyMedium,
    TextStyle? bodySmall,
    TextStyle? labelLarge,
    TextStyle? labelMedium,
    TextStyle? labelSmall,
    TextStyle? amountLarge,
    TextStyle? amountMedium,
    TextStyle? amountSmall,
    TextStyle? numberMedium,
    TextStyle? numberSmall,
  }) {
    return AppTextTheme(
      displayLarge: displayLarge ?? this.displayLarge,
      displayMedium: displayMedium ?? this.displayMedium,
      headlineLarge: headlineLarge ?? this.headlineLarge,
      headlineMedium: headlineMedium ?? this.headlineMedium,
      titleLarge: titleLarge ?? this.titleLarge,
      titleMedium: titleMedium ?? this.titleMedium,
      titleSmall: titleSmall ?? this.titleSmall,
      bodyLarge: bodyLarge ?? this.bodyLarge,
      bodyMedium: bodyMedium ?? this.bodyMedium,
      bodySmall: bodySmall ?? this.bodySmall,
      labelLarge: labelLarge ?? this.labelLarge,
      labelMedium: labelMedium ?? this.labelMedium,
      labelSmall: labelSmall ?? this.labelSmall,
      amountLarge: amountLarge ?? this.amountLarge,
      amountMedium: amountMedium ?? this.amountMedium,
      amountSmall: amountSmall ?? this.amountSmall,
      numberMedium: numberMedium ?? this.numberMedium,
      numberSmall: numberSmall ?? this.numberSmall,
    );
  }

  @override
  AppTextTheme lerp(covariant ThemeExtension<AppTextTheme>? other, double t) {
    if (other is! AppTextTheme) return this;
    return AppTextTheme(
      displayLarge: TextStyle.lerp(displayLarge, other.displayLarge, t)!,
      displayMedium: TextStyle.lerp(displayMedium, other.displayMedium, t)!,
      headlineLarge: TextStyle.lerp(headlineLarge, other.headlineLarge, t)!,
      headlineMedium: TextStyle.lerp(headlineMedium, other.headlineMedium, t)!,
      titleLarge: TextStyle.lerp(titleLarge, other.titleLarge, t)!,
      titleMedium: TextStyle.lerp(titleMedium, other.titleMedium, t)!,
      titleSmall: TextStyle.lerp(titleSmall, other.titleSmall, t)!,
      bodyLarge: TextStyle.lerp(bodyLarge, other.bodyLarge, t)!,
      bodyMedium: TextStyle.lerp(bodyMedium, other.bodyMedium, t)!,
      bodySmall: TextStyle.lerp(bodySmall, other.bodySmall, t)!,
      labelLarge: TextStyle.lerp(labelLarge, other.labelLarge, t)!,
      labelMedium: TextStyle.lerp(labelMedium, other.labelMedium, t)!,
      labelSmall: TextStyle.lerp(labelSmall, other.labelSmall, t)!,
      amountLarge: TextStyle.lerp(amountLarge, other.amountLarge, t)!,
      amountMedium: TextStyle.lerp(amountMedium, other.amountMedium, t)!,
      amountSmall: TextStyle.lerp(amountSmall, other.amountSmall, t)!,
      numberMedium: TextStyle.lerp(numberMedium, other.numberMedium, t)!,
      numberSmall: TextStyle.lerp(numberSmall, other.numberSmall, t)!,
    );
  }
}

extension AppTextThemeX on BuildContext {
  AppTextTheme get appTextTheme =>
      Theme.of(this).extension<AppTextTheme>() ?? AppTextTheme.light;
}
