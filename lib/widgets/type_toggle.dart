import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Dua tombol pill: Income (hijau) dan Expense (merah).
class TypeToggle extends StatelessWidget {
  final bool? value;
  final ValueChanged<bool?> onChanged;

  /// true (default): menekan pill aktif membatalkan pilihan
  /// false: salah satu pill selalu aktif
  final bool allowDeselect;

  const TypeToggle({
    super.key,
    required this.value,
    required this.onChanged,
    this.allowDeselect = true,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _Pill(
            label: 'Income',
            color: AppColors.incomeButton,
            active: value != false,
            onTap: () =>
                onChanged(value == true && allowDeselect ? null : true),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _Pill(
            label: 'Expense',
            color: AppColors.expenseButton,
            active: value != true,
            onTap: () =>
                onChanged(value == false && allowDeselect ? null : false),
          ),
        ),
      ],
    );
  }
}

class _Pill extends StatelessWidget {
  final String label;
  final Color color;
  final bool active;
  final VoidCallback onTap;

  const _Pill({
    required this.label,
    required this.color,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: active ? color : AppColors.inactive,
      elevation: 3,
      shape: const StadiumBorder(),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onTap,
        child: SizedBox(
          height: 38,
          child: Center(
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
