import 'package:flutter/material.dart';

import '../data/categories.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/transaction_tile.dart';
import '../widgets/type_toggle.dart';
import 'add_transaction_screen.dart';

class HistoryScreen extends StatefulWidget {
  final VoidCallback onBack;

  const HistoryScreen({super.key, required this.onBack});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  bool? _isIncome;
  String? _category;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false, // padding bawah diatur di list (ada nav bar)
      child: ListenableBuilder(
        listenable: AppState.instance,
        builder: (context, _) {
          final filtered = AppState.instance.transactions.where((t) {
            if (_isIncome != null && t.isIncome != _isIncome) return false;
            if (_category != null && t.category != _category) return false;
            return true;
          }).toList();

          final categories = _isIncome == null
              ? const <String>[]
              : (_isIncome! ? incomeCategories : expenseCategories);

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(4, 4, 4, 0),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: widget.onBack,
                      icon: const Icon(Icons.arrow_back),
                    ),
                    const Expanded(
                      child: Center(
                        child: Text(
                          'Transaction History',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 48), // penyeimbang tombol back
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                child: TypeToggle(
                  value: _isIncome,
                  onChanged: (v) => setState(() {
                    _isIncome = v;
                    _category = null;
                  }),
                ),
              ),
              if (categories.isNotEmpty)
                SizedBox(
                  height: 34,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: categories.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (context, i) {
                      final c = categories[i];
                      return _CategoryChip(
                        label: shortCategory(c),
                        selected: _category == c,
                        // tekan lagi = batalkan filter kategori
                        onTap: () => setState(
                          () => _category = _category == c ? null : c,
                        ),
                      );
                    },
                  ),
                ),
              const SizedBox(height: 12),
              Expanded(
                child: filtered.isEmpty
                    ? const Padding(
                        padding: EdgeInsets.only(
                          bottom: AppLayout.bottomNavHeight,
                        ),
                        child: Center(
                          child: Text(
                            'No transaction found',
                            style: TextStyle(
                              color: Colors.red,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(
                          16,
                          0,
                          16,
                          24 + AppLayout.bottomNavHeight,
                        ),
                        itemCount: filtered.length,
                        itemBuilder: (context, i) {
                          final t = filtered[i];
                          return TransactionTile(
                            transaction: t,
                            onTap: () => AddTransactionScreen.open(
                              context,
                              transaction: t,
                            ),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _CategoryChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? AppColors.primary : AppColors.inactive,
      shape: const StadiumBorder(),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: selected ? Colors.white : Colors.black54,
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
