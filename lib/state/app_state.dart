import 'package:flutter/foundation.dart';

import '../data/dummy_data.dart';
import '../models/transaction_model.dart';
import '../models/user_model.dart';

class AppState extends ChangeNotifier {
  AppState._() {
    _users.add(dummyUser);
    _transactionsByUser[_key(dummyUser.username)] = buildDummyTransactions();
  }

  static final AppState instance = AppState._();

  final List<UserModel> _users = [];
  final Map<String, List<TransactionModel>> _transactionsByUser = {};
  UserModel? _currentUser;

  static String _key(String username) => username.trim().toLowerCase();

  static bool _sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  // ---------- User ----------

  UserModel? get currentUser => _currentUser;

  bool login(String username, String password) {
    for (final user in _users) {
      if (_key(user.username) == _key(username) && user.password == password) {
        _currentUser = user;
        notifyListeners();
        return true;
      }
    }
    return false;
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }

  bool register(UserModel user) {
    if (_users.any((u) => _key(u.username) == _key(user.username)))
      return false;
    _users.add(user);
    _transactionsByUser[_key(user.username)] = [];
    return true;
  }

  void updateProfile(UserModel updated) {
    final index = _users.indexWhere(
      (u) => _key(u.username) == _key(updated.username),
    );
    if (index == -1) return;
    _users[index] = updated;
    _currentUser = updated;
    notifyListeners();
  }

  // ---------- Transaksi ----------

  List<TransactionModel>? get _currentList {
    final user = _currentUser;
    if (user == null) return null;
    return _transactionsByUser[_key(user.username)];
  }

  List<TransactionModel> get transactions =>
      List.unmodifiable(_currentList ?? const <TransactionModel>[]);

  void _insertSorted(
    List<TransactionModel> list,
    TransactionModel transaction,
  ) {
    final index = list.indexWhere((t) => !t.date.isAfter(transaction.date));
    list.insert(index == -1 ? list.length : index, transaction);
  }

  void addTransaction(TransactionModel transaction) {
    final list = _currentList;
    if (list == null) return;
    _insertSorted(list, transaction);
    notifyListeners();
  }

  void updateTransaction(TransactionModel old, TransactionModel updated) {
    final list = _currentList;
    if (list == null) return;
    final index = list.indexOf(old);
    if (index == -1) return;

    if (_sameDay(old.date, updated.date)) {
      list[index] = updated;
    } else {
      list.removeAt(index);
      _insertSorted(list, updated);
    }
    notifyListeners();
  }

  void deleteTransaction(TransactionModel transaction) {
    final list = _currentList;
    if (list == null) return;
    if (list.remove(transaction)) notifyListeners();
  }

  int _sum({required bool income, bool onlyToday = false}) {
    final now = DateTime.now();
    int total = 0;
    for (final t in transactions) {
      if (t.isIncome != income) continue;
      if (onlyToday && !_sameDay(t.date, now)) continue;
      total += t.amount;
    }
    return total;
  }

  int get balance => _sum(income: true) - _sum(income: false);
  int get todayIncome => _sum(income: true, onlyToday: true);
  int get todayExpense => _sum(income: false, onlyToday: true);
}
