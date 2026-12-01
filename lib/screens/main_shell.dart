import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'add_transaction_screen.dart';
import 'history_screen.dart';
import 'home_screen.dart';
import 'profile_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;
  bool _showHistory = false;

  void _selectTab(int index) {
    setState(() {
      _index = index;
      _showHistory = false;
    });
  }

  Widget _buildBody() {
    if (_index == 1) return const ProfileScreen();
    if (_showHistory) {
      return HistoryScreen(onBack: () => setState(() => _showHistory = false));
    }
    return HomeScreen(onSeeAll: () => setState(() => _showHistory = true));
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_showHistory,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && _showHistory) setState(() => _showHistory = false);
      },
      child: Scaffold(
        body: _buildBody(),
        floatingActionButton: FloatingActionButton(
          onPressed: () => AddTransactionScreen.open(context),
          backgroundColor: AppColors.primary,
          shape: const CircleBorder(),
          child: const Icon(Icons.add, color: Colors.white, size: 32),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: BottomAppBar(
          color: Colors.white,
          surfaceTintColor: Colors.transparent,
          elevation: 8,
          height: 70,
          padding: EdgeInsets.zero,
          shape: const CircularNotchedRectangle(),
          notchMargin: 8,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(
                icon: Icons.home_rounded,
                label: 'Home',
                selected: _index == 0,
                onTap: () => _selectTab(0),
              ),
              const SizedBox(width: 48),
              _NavItem(
                icon: Icons.person_rounded,
                label: 'User',
                selected: _index == 1,
                onTap: () => _selectTab(1),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.primary : Colors.grey;
    return InkWell(
      onTap: onTap,
      child: SizedBox(
        width: 72,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 28),
            Text(label, style: TextStyle(color: color, fontSize: 11)),
          ],
        ),
      ),
    );
  }
}
