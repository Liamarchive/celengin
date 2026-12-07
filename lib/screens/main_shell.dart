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
        extendBody: true,
        // Body sengaja memanjang sampai ke bawah layar (extendBody) dan
        // TIDAK dibungkus padding, supaya konten tidak terpotong garis di
        // atas nav bar. Tiap layar memberi padding bawah sendiri
        // (AppLayout.bottomNavHeight) agar item terakhir tetap bisa dijangkau.
        body: _buildBody(),
        bottomNavigationBar: SizedBox(
          height: AppLayout.bottomNavHeight,
          child: Stack(
            alignment: Alignment.bottomCenter,
            clipBehavior: Clip.none,
            children: [
              // Background putih + lengkung atas + shadow
              Positioned.fill(
                child: CustomPaint(
                  painter: _CurvedNavPainter(),
                ),
              ),
              // Tombol '+' ungu di tengah lengkungan
              Positioned(
                top: 10,
                child: Container(
                  width: 54,
                  height: 54,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primary,
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 8,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    shape: const CircleBorder(),
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () => AddTransactionScreen.open(context),
                      child: const Icon(
                        Icons.add,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),
                  ),
                ),
              ),
              // Item navigasi Home dan User
              SizedBox(
                height: 66,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _NavItem(
                      icon: _index == 0
                          ? Icons.home_rounded
                          : Icons.home_outlined,
                      label: 'Home',
                      selected: _index == 0,
                      onTap: () => _selectTab(0),
                    ),
                    const SizedBox(width: 64),
                    _NavItem(
                      icon: _index == 1
                          ? Icons.person_rounded
                          : Icons.person_outline_rounded,
                      label: 'User',
                      selected: _index == 1,
                      onTap: () => _selectTab(1),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CurvedNavPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    const barTop = 22.0;
    final center = w / 2;

    final path = Path()
      ..moveTo(0, barTop)
      ..lineTo(center - 52, barTop)
      ..cubicTo(
        center - 34,
        barTop,
        center - 34,
        0,
        center,
        0,
      )
      ..cubicTo(
        center + 34,
        0,
        center + 34,
        barTop,
        center + 52,
        barTop,
      )
      ..lineTo(w, barTop)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();

    // Shadow blur yang konsisten di Flutter Web
    final shadowPaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.14)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);

    canvas.save();
    canvas.translate(0, -3);
    canvas.drawPath(path, shadowPaint);
    canvas.restore();

    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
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
            Icon(icon, color: color, size: 26),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 11,
                fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}