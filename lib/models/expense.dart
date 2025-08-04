import 'package:flutter/material.dart';

enum ExpenseCategory {
  food,
  shopping,
  entertainment,
  travel,
  utilities,
  healthcare,
  education,
  transportation,
  groceries,
  dining,
  other,
}

class Expense {
  final String id;
  final String cardId;
  final double amount;
  final ExpenseCategory category;
  final String merchant;
  final DateTime date;
  final String? description;
  final bool isEMI;
  final int? emiMonths;
  final double? emiAmount;

  Expense({
    required this.id,
    required this.cardId,
    required this.amount,
    required this.category,
    required this.merchant,
    required this.date,
    this.description,
    this.isEMI = false,
    this.emiMonths,
    this.emiAmount,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'cardId': cardId,
      'amount': amount,
      'category': category.name,
      'merchant': merchant,
      'date': date.toIso8601String(),
      'description': description,
      'isEMI': isEMI,
      'emiMonths': emiMonths,
      'emiAmount': emiAmount,
    };
  }

  factory Expense.fromJson(Map<String, dynamic> json) {
    return Expense(
      id: json['id'],
      cardId: json['cardId'],
      amount: json['amount'].toDouble(),
      category: ExpenseCategory.values.firstWhere(
        (e) => e.name == json['category'],
      ),
      merchant: json['merchant'],
      date: DateTime.parse(json['date']),
      description: json['description'],
      isEMI: json['isEMI'] ?? false,
      emiMonths: json['emiMonths'],
      emiAmount: json['emiAmount']?.toDouble(),
    );
  }

  Expense copyWith({
    String? id,
    String? cardId,
    double? amount,
    ExpenseCategory? category,
    String? merchant,
    DateTime? date,
    String? description,
    bool? isEMI,
    int? emiMonths,
    double? emiAmount,
  }) {
    return Expense(
      id: id ?? this.id,
      cardId: cardId ?? this.cardId,
      amount: amount ?? this.amount,
      category: category ?? this.category,
      merchant: merchant ?? this.merchant,
      date: date ?? this.date,
      description: description ?? this.description,
      isEMI: isEMI ?? this.isEMI,
      emiMonths: emiMonths ?? this.emiMonths,
      emiAmount: emiAmount ?? this.emiAmount,
    );
  }
}

extension ExpenseCategoryExtension on ExpenseCategory {
  String get displayName {
    switch (this) {
      case ExpenseCategory.food:
        return 'Food';
      case ExpenseCategory.shopping:
        return 'Shopping';
      case ExpenseCategory.entertainment:
        return 'Entertainment';
      case ExpenseCategory.travel:
        return 'Travel';
      case ExpenseCategory.utilities:
        return 'Utilities';
      case ExpenseCategory.healthcare:
        return 'Healthcare';
      case ExpenseCategory.education:
        return 'Education';
      case ExpenseCategory.transportation:
        return 'Transportation';
      case ExpenseCategory.groceries:
        return 'Groceries';
      case ExpenseCategory.dining:
        return 'Dining';
      case ExpenseCategory.other:
        return 'Other';
    }
  }

  IconData get icon {
    switch (this) {
      case ExpenseCategory.food:
        return Icons.restaurant;
      case ExpenseCategory.shopping:
        return Icons.shopping_bag;
      case ExpenseCategory.entertainment:
        return Icons.movie;
      case ExpenseCategory.travel:
        return Icons.flight;
      case ExpenseCategory.utilities:
        return Icons.electric_bolt;
      case ExpenseCategory.healthcare:
        return Icons.medical_services;
      case ExpenseCategory.education:
        return Icons.school;
      case ExpenseCategory.transportation:
        return Icons.directions_car;
      case ExpenseCategory.groceries:
        return Icons.shopping_cart;
      case ExpenseCategory.dining:
        return Icons.local_dining;
      case ExpenseCategory.other:
        return Icons.more_horiz;
    }
  }

  Color get color {
    switch (this) {
      case ExpenseCategory.food:
        return Colors.orange;
      case ExpenseCategory.shopping:
        return Colors.pink;
      case ExpenseCategory.entertainment:
        return Colors.purple;
      case ExpenseCategory.travel:
        return Colors.blue;
      case ExpenseCategory.utilities:
        return Colors.yellow;
      case ExpenseCategory.healthcare:
        return Colors.red;
      case ExpenseCategory.education:
        return Colors.green;
      case ExpenseCategory.transportation:
        return Colors.indigo;
      case ExpenseCategory.groceries:
        return Colors.teal;
      case ExpenseCategory.dining:
        return Colors.amber;
      case ExpenseCategory.other:
        return Colors.grey;
    }
  }
} 