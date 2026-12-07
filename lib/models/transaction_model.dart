import 'package:flutter/material.dart';

class TransactionModel {
  final int? id; // dari database; null kalau belum disimpan
  final String category;
  final int amount; // selalu positif, jenisnya dilihat dari isIncome
  final bool isIncome;
  final DateTime date;
  final String description;

  const TransactionModel({
    this.id,
    required this.category,
    required this.amount,
    required this.isIncome,
    required this.date,
    this.description = '',
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id'] as int,
      category: json['category'] as String,
      amount: json['amount'] as int,
      isIncome: json['is_income'] as bool,
      date: DateTime.parse(json['date'] as String),
      description: json['description'] as String? ?? '',
    );
  }

  IconData get icon {
    switch (category) {
      case 'Housing & Utilities':
        return Icons.home_rounded;
      case 'Salary':
        return Icons.payments_rounded;
      case 'Transport':
        return Icons.directions_bus_rounded;
      case 'Food & Dining':
        return Icons.lunch_dining_rounded;
      case 'Entertainment':
        return Icons.movie_rounded;
      case 'Investment':
        return Icons.trending_up_rounded;
      case 'Others':
        return Icons.more_horiz_rounded;
      default:
        return Icons.category_rounded;
    }
  }
}
