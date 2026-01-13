import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../models/expense.dart';

class ExpenseProvider extends ChangeNotifier {
  final List<Expense> _expenses = [];
  final List<String> _categories = [
    'Food',
    'Transport',
    'Entertainment',
    'Shopping',
    'Bills',
    'Health',
    'Other',
  ];

  DateTime _filterStartDate = DateTime.now().subtract(const Duration(days: 30));
  DateTime _filterEndDate = DateTime.now();

  List<Expense> get expenses => List.unmodifiable(_expenses);
  List<String> get categories => List.unmodifiable(_categories);
  DateTime get filterStartDate => _filterStartDate;
  DateTime get filterEndDate => _filterEndDate;

  List<Expense> get filteredExpenses {
    final startOfDay = DateTime(
      _filterStartDate.year,
      _filterStartDate.month,
      _filterStartDate.day,
    );
    final endOfDay = DateTime(
      _filterEndDate.year,
      _filterEndDate.month,
      _filterEndDate.day,
      23,
      59,
      59,
    );

    return _expenses.where((expense) {
      return expense.date.isAfter(startOfDay.subtract(const Duration(seconds: 1))) &&
          expense.date.isBefore(endOfDay.add(const Duration(seconds: 1)));
    }).toList()
      ..sort((a, b) => b.date.compareTo(a.date));
  }

  double get totalAmount {
    return filteredExpenses.fold(0.0, (sum, expense) => sum + expense.amount);
  }

  Map<String, double> get categoryTotals {
    final Map<String, double> totals = {};
    for (final expense in filteredExpenses) {
      totals[expense.category] = (totals[expense.category] ?? 0) + expense.amount;
    }
    return totals;
  }

  void addExpense({
    required String category,
    required DateTime date,
    required double amount,
    String? description,
  }) {
    final expense = Expense(
      id: const Uuid().v4(),
      category: category,
      date: date,
      amount: amount,
      description: description?.trim().isEmpty == true ? null : description?.trim(),
    );
    _expenses.add(expense);
    notifyListeners();
  }

  void addCategory(String category) {
    final trimmed = category.trim();
    if (trimmed.isNotEmpty && !_categories.contains(trimmed)) {
      _categories.add(trimmed);
      notifyListeners();
    }
  }

  void setDateRange(DateTime start, DateTime end) {
    _filterStartDate = start;
    _filterEndDate = end;
    notifyListeners();
  }

  void deleteExpense(String id) {
    _expenses.removeWhere((expense) => expense.id == id);
    notifyListeners();
  }
}
