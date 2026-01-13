class Expense {
  final String id;
  final String category;
  final DateTime date;
  final double amount;
  final String? description;

  Expense({
    required this.id,
    required this.category,
    required this.date,
    required this.amount,
    this.description,
  });

  Expense copyWith({
    String? id,
    String? category,
    DateTime? date,
    double? amount,
    String? description,
  }) {
    return Expense(
      id: id ?? this.id,
      category: category ?? this.category,
      date: date ?? this.date,
      amount: amount ?? this.amount,
      description: description ?? this.description,
    );
  }
}
