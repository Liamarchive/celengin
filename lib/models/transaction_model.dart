import 'package:flutter/material.dart';

class TransactionModel {
  final String category;
  final int amount; // selalu positif, jenisnya dilihat dari isIncome
  final bool isIncome;
  final DateTime date;
  final String description;

  const TransactionModel({
    required this.category,
    required this.amount,
    required this.isIncome,
    required this.date,
    this.description = '',
  });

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
      default:
        return Icons.category_rounded;
    }
  }
}
