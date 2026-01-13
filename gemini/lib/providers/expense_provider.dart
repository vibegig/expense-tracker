import 'package:flutter/material.dart';
import '../models/expense.dart';

class ExpenseProvider with ChangeNotifier {
  // Predefined categories
  List<String> _categories = [
    'Food',
    'Transport',
    'Entertainment',
    'Shopping',
    'Bills',
    'Health',
    'Other'
  ];

  final List<Expense> _expenses = [];

  List<String> get categories => _categories;
  List<Expense> get expenses => List.unmodifiable(_expenses);

  void addCategory(String category) {
    if (!_categories.contains(category)) {
      _categories.add(category);
      notifyListeners();
    }
  }

  void addExpense(Expense expense) {
    _expenses.insert(0, expense); // Add to top
    notifyListeners();
  }

  void removeExpense(String id) {
    _expenses.removeWhere((e) => e.id == id);
    notifyListeners();
  }

  // Filter logic
  List<Expense> getExpensesByDateRange(DateTime start, DateTime end) {
    return _expenses.where((expense) {
      return expense.date.isAfter(start.subtract(const Duration(seconds: 1))) &&
             expense.date.isBefore(end.add(const Duration(seconds: 1)));
    }).toList();
  }

  double getTotalAmount(List<Expense> filteredExpenses) {
    return filteredExpenses.fold(0.0, (sum, item) => sum + item.amount);
  }

  Map<String, double> getCategoryBreakdown(List<Expense> filteredExpenses) {
    final Map<String, double> breakdown = {};
    for (var expense in filteredExpenses) {
      if (!breakdown.containsKey(expense.category)) {
        breakdown[expense.category] = 0.0;
      }
      breakdown[expense.category] = breakdown[expense.category]! + expense.amount;
    }
    return breakdown;
  }
}
