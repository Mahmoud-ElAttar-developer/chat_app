import 'package:material_ui/material_ui.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData get lightTheme {
    final baseBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: AppColors.borderPink),
    );
    final errBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: AppColors.red),
    );
    return ThemeData(
      inputDecorationTheme: InputDecorationTheme(
        prefixIconColor: AppColors.black,
        enabledBorder: baseBorder,
        focusedBorder: baseBorder,
        errorBorder: errBorder,
        focusedErrorBorder: errBorder,
      ),
    );
  }
}
