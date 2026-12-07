import 'package:flutter/material.dart';

import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../utils/format.dart';
import '../widgets/gauge_chart.dart';
import '../widgets/transaction_tile.dart';
import 'add_transaction_screen.dart';

/// Jumlah transaksi terbaru di Home. Sisanya lewat "See all" (History).
const int _homeTransactionLimit = 10;

class HomeScreen extends StatelessWidget {
  final VoidCallback onSeeAll;

  const HomeScreen({super.key, required this.onSeeAll});

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning,';
    if (hour < 17) return 'Good Afternoon,';
    return 'Good Evening,';
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false, // padding bawah diatur di ListView (ada nav bar)
      child: ListenableBuilder(
        listenable: AppState.instance,
        builder: (context, _) {
          final state = AppState.instance;
          final recent =
              state.transactions.take(_homeTransactionLimit).toList();

          return ListView(
            padding: const EdgeInsets.fromLTRB(
              16,
              16,
              16,
              24 + AppLayout.bottomNavHeight,
            ),
            children: [
              Text(_greeting(), style: const TextStyle(fontSize: 13)),
              Text(
                state.currentUser?.fullName ?? 'Guest',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              _BalanceCard(balance: state.balance),
              const SizedBox(height: 22),
              const Text(
                'Today',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  GaugeChart(
                    values: state.todayTotalsByCategory(isIncome: true),
                    colors: AppColors.incomeGauge,
                    icon: Icons.arrow_downward,
                    label: 'Income',
                    amountText: formatRupiah(state.todayIncome),
                  ),
                  GaugeChart(
                    values: state.todayTotalsByCategory(isIncome: false),
                    colors: AppColors.expenseGauge,
                    icon: Icons.arrow_upward,
                    label: 'Expense',
                    amountText: formatRupiah(state.todayExpense),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Transaction History',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                  GestureDetector(
                    onTap: onSeeAll,
                    child: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 4, horizontal: 2),
                      child: Text('See all', style: TextStyle(fontSize: 11)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              if (recent.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 32),
                  child: Center(
                    child: Text(
                      'No transactions yet',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ),
                )
              else
                ...recent.map(
                  (t) => TransactionTile(
                    transaction: t,
                    onTap: () =>
                        AddTransactionScreen.open(context, transaction: t),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _BalanceCard extends StatelessWidget {
  final int balance;

  const _BalanceCard({required this.balance});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned(
          top: -8,
          left: 18,
          right: 18,
          child: Container(
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.primaryDark,
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        ),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 12,
                offset: Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Total Balance',
                style: TextStyle(color: Colors.white, fontSize: 13),
              ),
              const SizedBox(height: 8),
              Text(
                formatRupiah(balance),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
