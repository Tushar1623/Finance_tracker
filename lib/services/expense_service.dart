import 'package:flutter/material.dart';
import '../models/expense.dart';

class ExpenseService extends ChangeNotifier {
  List<Expense> _expenses = [];
  bool _isLoading = false;

  List<Expense> get expenses => _expenses;
  bool get isLoading => _isLoading;

  double get totalExpenses {
    return _expenses.fold(0, (sum, expense) => sum + expense.amount);
  }

  Map<ExpenseCategory, double> get categoryWiseExpenses {
    final Map<ExpenseCategory, double> categoryMap = {};
    for (final expense in _expenses) {
      categoryMap[expense.category] = 
        (categoryMap[expense.category] ?? 0) + expense.amount;
    }
    return categoryMap;
  }

  List<Expense> getExpensesByCard(String cardId) {
    return _expenses.where((expense) => expense.cardId == cardId).toList();
  }

  List<Expense> getExpensesByDateRange(DateTime start, DateTime end) {
    return _expenses.where((expense) => 
      expense.date.isAfter(start.subtract(const Duration(days: 1))) &&
      expense.date.isBefore(end.add(const Duration(days: 1)))
    ).toList();
  }

  Map<String, double> getMonthlyExpenses() {
    final Map<String, double> monthlyMap = {};
    for (final expense in _expenses) {
      final monthKey = '${expense.date.year}-${expense.date.month.toString().padLeft(2, '0')}';
      monthlyMap[monthKey] = (monthlyMap[monthKey] ?? 0) + expense.amount;
    }
    return monthlyMap;
  }

  void loadMockData() {
    // Start with empty data - no mock data loaded
    _expenses = [];
    _isLoading = false;
    notifyListeners();
  }

  void addExpense(Expense expense) {
    _expenses.add(expense);
    notifyListeners();
  }

  void updateExpense(Expense expense) {
    final index = _expenses.indexWhere((e) => e.id == expense.id);
    if (index != -1) {
      _expenses[index] = expense;
      notifyListeners();
    }
  }

  void deleteExpense(String expenseId) {
    _expenses.removeWhere((expense) => expense.id == expenseId);
    notifyListeners();
  }

  Expense? getExpenseById(String expenseId) {
    try {
      return _expenses.firstWhere((expense) => expense.id == expenseId);
    } catch (e) {
      return null;
    }
  }

  List<Expense> getExpensesByCategory(ExpenseCategory category) {
    return _expenses.where((expense) => expense.category == category).toList();
  }

  double getTotalExpensesByCard(String cardId) {
    return _expenses
        .where((expense) => expense.cardId == cardId)
        .fold(0, (sum, expense) => sum + expense.amount);
  }
} 