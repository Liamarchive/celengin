import 'package:flutter/foundation.dart';

import '../data/categories.dart';
import '../models/transaction_model.dart';
import '../models/user_model.dart';
import '../services/api_service.dart';

/// State global aplikasi. Data diambil dari database lewat ApiService.
/// Semua method async melempar [ApiException] kalau gagal.
class AppState extends ChangeNotifier {
  AppState._();
  static final AppState instance = AppState._();

  int? _userId; // id user di database (UserModel sengaja tidak punya id)
  UserModel? _currentUser;
  List<TransactionModel> _transactions = [];

  UserModel? get currentUser => _currentUser;

  /// Urutan dari server: tanggal terbaru dulu.
  List<TransactionModel> get transactions => List.unmodifiable(_transactions);

  int get balance => _transactions.fold(
        0,
        (sum, t) => t.isIncome ? sum + t.amount : sum - t.amount,
      );

  bool _isToday(DateTime d) {
    final n = DateTime.now();
    return d.year == n.year && d.month == n.month && d.day == n.day;
  }

  int get todayIncome => _transactions
      .where((t) => t.isIncome && _isToday(t.date))
      .fold(0, (sum, t) => sum + t.amount);

  int get todayExpense => _transactions
      .where((t) => !t.isIncome && _isToday(t.date))
      .fold(0, (sum, t) => sum + t.amount);

  /// Total hari ini per kategori, urutannya sama dengan [incomeCategories] /
  /// [expenseCategories] (dipakai gauge di Home). Kategori yang tidak dikenal
  /// dihitung sebagai 'Others'.
  List<int> todayTotalsByCategory({required bool isIncome}) {
    final categories = isIncome ? incomeCategories : expenseCategories;
    final othersIndex = categories.indexOf(othersCategory);
    final totals = List<int>.filled(categories.length, 0);

    for (final t in _transactions) {
      if (t.isIncome != isIncome || !_isToday(t.date)) continue;
      var i = categories.indexOf(t.category);
      if (i < 0) i = othersIndex;
      totals[i] += t.amount;
    }
    return totals;
  }

  // ------------------------- AUTH -------------------------

  Future<void> login(String username, String password) async {
    final result = await ApiService.login(username, password);
    final list = await ApiService.fetchTransactions(result.id);
    _userId = result.id;
    _currentUser = result.user;
    _transactions = list;
    notifyListeners();
  }

  Future<void> register(UserModel user) => ApiService.register(user);

  Future<void> logout() async {
    _userId = null;
    _currentUser = null;
    _transactions = [];
    notifyListeners();
  }

  Future<void> updateProfile(UserModel updated) async {
    await ApiService.updateProfile(_userId!, updated);
    _currentUser = updated;
    notifyListeners();
  }

  // ----------------------- TRANSAKSI -----------------------

  Future<void> _reload() async {
    _transactions = await ApiService.fetchTransactions(_userId!);
    notifyListeners();
  }

  Future<void> addTransaction(TransactionModel t) async {
    await ApiService.addTransaction(_userId!, t);
    await _reload();
  }

  Future<void> updateTransaction(
    TransactionModel old,
    TransactionModel updated,
  ) async {
    await ApiService.updateTransaction(_userId!, old.id!, updated);
    await _reload();
  }

  Future<void> deleteTransaction(TransactionModel t) async {
    await ApiService.deleteTransaction(_userId!, t.id!);
    await _reload();
  }
}