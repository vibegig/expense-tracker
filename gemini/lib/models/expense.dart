import 'package:uuid/uuid.dart';

class Expense {
  final String id;
  final String category;
  final DateTime date;
  final double amount;
  final String? description;

  Expense({
    String? id,
    required this.category,
    required this.date,
    required this.amount,
    this.description,
  }) : id = id ?? const Uuid().v4();
}
