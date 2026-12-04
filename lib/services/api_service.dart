import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/transaction_model.dart';
import '../models/user_model.dart';

/// Error yang pesannya aman ditampilkan langsung ke user (snackbar).
class ApiException implements Exception {
  final String message;
  const ApiException(this.message);

  @override
  String toString() => message;
}

class LoginResult {
  final int id;
  final UserModel user;
  const LoginResult(this.id, this.user);
}

class ApiService {
  // Chrome / Edge / Windows desktop : http://localhost/celengin_api
  // Android emulator                : http://10.0.2.2/celengin_api
  // HP asli (satu WiFi dengan PC)   : http://IP_PC_KAMU/celengin_api
  static const String baseUrl = 'http://10.0.2.2/celengin_api';

  static const _headers = {'Content-Type': 'application/json'};
  static const _timeout = Duration(seconds: 10);

  /// Semua request lewat sini: kegagalan jaringan jadi ApiException.
  static Future<http.Response> _send(
    Future<http.Response> Function() request,
  ) async {
    try {
      return await request().timeout(_timeout);
    } catch (_) {
      throw const ApiException(
        'Tidak bisa terhubung ke server. Pastikan Apache & MySQL di XAMPP menyala.',
      );
    }
  }

  /// Ambil pesan {"error": "..."} dari server, atau pakai [fallback].
  static String _errorMessage(http.Response res, String fallback) {
    try {
      final body = jsonDecode(res.body);
      if (body is Map && body['error'] is String) {
        return body['error'] as String;
      }
    } catch (_) {}
    return '$fallback (kode ${res.statusCode})';
  }

  static String _fmtDate(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  static Map<String, dynamic> _txBody(int userId, TransactionModel t) => {
        'user_id': userId,
        'category': t.category,
        'amount': t.amount,
        'is_income': t.isIncome,
        'date': _fmtDate(t.date),
        'description': t.description,
      };

  // ------------------------- USER -------------------------

  static Future<LoginResult> login(String username, String password) async {
    final res = await _send(
      () => http.post(
        Uri.parse('$baseUrl/login.php'),
        headers: _headers,
        body: jsonEncode({'username': username, 'password': password}),
      ),
    );
    if (res.statusCode != 200) {
      throw ApiException(_errorMessage(res, 'Login gagal'));
    }

    final j = jsonDecode(res.body) as Map<String, dynamic>;
    return LoginResult(
      int.parse('${j['id']}'),
      UserModel(
        username: j['username'] as String,
        password: '', // server tidak pernah mengirim password
        fullName: j['full_name'] as String,
        email: j['email'] as String,
        dateOfBirth: j['date_of_birth'] as String,
        gender: j['gender'] as String,
        phone: j['phone'] as String,
      ),
    );
  }

  static Future<void> register(UserModel u) async {
    final res = await _send(
      () => http.post(
        Uri.parse('$baseUrl/register.php'),
        headers: _headers,
        body: jsonEncode({
          'username': u.username,
          'password': u.password,
          'full_name': u.fullName,
          'email': u.email,
          'date_of_birth': u.dateOfBirth,
          'gender': u.gender,
          'phone': u.phone,
        }),
      ),
    );
    if (res.statusCode != 201) {
      throw ApiException(_errorMessage(res, 'Registrasi gagal'));
    }
  }

  static Future<void> updateProfile(int userId, UserModel u) async {
    final res = await _send(
      () => http.post(
        Uri.parse('$baseUrl/update_profile.php'),
        headers: _headers,
        body: jsonEncode({
          'id': userId,
          'full_name': u.fullName,
          'email': u.email,
          'date_of_birth': u.dateOfBirth,
          'gender': u.gender,
          'phone': u.phone,
        }),
      ),
    );
    if (res.statusCode != 200) {
      throw ApiException(_errorMessage(res, 'Gagal memperbarui profil'));
    }
  }

  // ----------------------- TRANSAKSI -----------------------

  static Future<List<TransactionModel>> fetchTransactions(int userId) async {
    final res = await _send(
      () => http.get(Uri.parse('$baseUrl/transactions.php?user_id=$userId')),
    );
    if (res.statusCode != 200) {
      throw ApiException(_errorMessage(res, 'Gagal memuat transaksi'));
    }
    return (jsonDecode(res.body) as List)
        .map((e) => TransactionModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  static Future<void> addTransaction(int userId, TransactionModel t) async {
    final res = await _send(
      () => http.post(
        Uri.parse('$baseUrl/transactions.php'),
        headers: _headers,
        body: jsonEncode(_txBody(userId, t)),
      ),
    );
    if (res.statusCode != 201) {
      throw ApiException(_errorMessage(res, 'Gagal menyimpan transaksi'));
    }
  }

  static Future<void> updateTransaction(
    int userId,
    int id,
    TransactionModel t,
  ) async {
    final res = await _send(
      () => http.put(
        Uri.parse('$baseUrl/transactions.php'),
        headers: _headers,
        body: jsonEncode({'id': id, ..._txBody(userId, t)}),
      ),
    );
    if (res.statusCode != 200) {
      throw ApiException(_errorMessage(res, 'Gagal mengubah transaksi'));
    }
  }

  static Future<void> deleteTransaction(int userId, int id) async {
    final res = await _send(
      () => http.delete(
        Uri.parse('$baseUrl/transactions.php?id=$id&user_id=$userId'),
      ),
    );
    if (res.statusCode != 200) {
      throw ApiException(_errorMessage(res, 'Gagal menghapus transaksi'));
    }
  }
}