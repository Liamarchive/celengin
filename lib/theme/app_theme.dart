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

  // Warna segmen gauge. Urutannya HARUS sama dengan incomeCategories /
  // expenseCategories (data/categories.dart): satu warna per kategori,
  // dan yang terakhir ('Others') abu-abu.
  static const Color gaugeOthers = Color(0xFF9E9E9E);
  static const List<Color> incomeGauge = [
    Color(0xFF1F7A1F), // Salary
    Color(0xFF6FE06F), // Investment
    gaugeOthers, // Others
  ];
  static const List<Color> expenseGauge = [
    Color(0xFF6B0F0F), // Housing & Utilities
    Color(0xFFD91414), // Food & Dining
    Color(0xFFFF6B6B), // Transport
    Color(0xFFFFB3B3), // Entertainment
    gaugeOthers, // Others
  ];
  // Gauge kosong (belum ada transaksi hari ini). Sengaja lebih terang
  // dari gaugeOthers supaya "kosong" beda dengan "Others".
  static const Color gaugeTrack = Color(0xFFE0E0E0);

  static const Color link = Color(0xFF3D1FD6);
}

/// Ukuran layout yang dipakai bersama beberapa layar.
class AppLayout {
  /// Tinggi bottom navigation bar di MainShell. Layar di dalam shell
  /// menambahkan padding bawah sebesar ini ke konten yang di-scroll supaya
  /// item terakhir tidak tertutup nav bar.
  static const double bottomNavHeight = 88;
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
