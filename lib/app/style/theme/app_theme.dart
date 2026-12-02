import 'package:kasbit/app/style/color/color_palette.dart';
import 'package:material_ui/material_ui.dart';

class AppTheme {
  new _();

  static ThemeData get light => ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: ColorPalette.brand60,
    ),
    scaffoldBackgroundColor: ColorPalette.white,
    useMaterial3: true,
  );
}
