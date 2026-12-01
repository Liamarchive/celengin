import 'package:flutter/material.dart';

/// Warna aplikasi
class AppColors {
  static const Color primary = Color(0xFF5B4BB0);
  static const Color primaryLight = Color(0xFF7B6BCF);
  static const Color primaryDark = Color(0xFF2E2260);

  static const Color income = Color(0xFF6FCF6F);
  static const Color expense = Color(0xFFFF7070);

  // Tombol pill Income / Expense
  static const Color incomeButton = Color(0xFF3BA53B);
  static const Color expenseButton = Color(0xFFD91414);
  static const Color inactive = Color(0xFFC4C4C4);

  // 3 warna segmen gauge
  static const List<Color> incomeGauge = [
    Color(0xFF1F7A1F),
    Color(0xFF3CB43C),
    Color(0xFF85FF85),
  ];
  static const List<Color> expenseGauge = [
    Color(0xFF6B0F0F),
    Color(0xFFD91414),
    Color(0xFFFF9C9C),
  ];
  static const Color gaugeTrack = Color(0xFFB0B0B0);

  static const Color link = Color(0xFF3D1FD6);
}

class AppTheme {
  static ThemeData get light => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
    scaffoldBackgroundColor: Colors.white,
  );

  /// Style input CustomTextField dan dropdown gender
  static InputDecoration inputDecoration({
    required String hint,
    required IconData icon,
    Color borderColor = AppColors.primary,
  }) {
    OutlineInputBorder border(Color color, [double width = 1]) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: color, width: width),
      );
    }

    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(fontSize: 12, color: Colors.grey.shade600),
      prefixIcon: Icon(icon, size: 20, color: Colors.black87),
      contentPadding: const EdgeInsets.symmetric(vertical: 14),
      errorStyle: const TextStyle(fontSize: 11),
      border: border(borderColor),
      enabledBorder: border(borderColor),
      focusedBorder: border(AppColors.primary, 1.5),
      errorBorder: border(Colors.red),
      focusedErrorBorder: border(Colors.red, 1.5),
    );
  }
}
