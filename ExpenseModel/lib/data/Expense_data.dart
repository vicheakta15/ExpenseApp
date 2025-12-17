import '../model/Expense.dart';

final List<Expense> initialExpenses = [
  Expense(title: 'KFC Crunchy Box', amount: 12.50, date: DateTime(2025, 1, 12), typeofExpense: ExpenseType.food),
  Expense(title: 'TukTuk to University', amount: 3.00, date: DateTime(2025, 1, 13), typeofExpense: ExpenseType.travel),
  Expense(title: 'Spotify Premium', amount: 6.99, date: DateTime(2025, 1, 1), typeofExpense: ExpenseType.leisure),
  Expense(title: 'Wireless Mouse', amount: 18.90, date: DateTime(2025, 1, 10), typeofExpense: ExpenseType.work),
  Expense(title: 'Brown Sugar Milk Tea', amount: 4.25, date: DateTime(2025, 1, 9), typeofExpense: ExpenseType.food),
  Expense(title: 'City Bus Pass', amount: 2.00, date: DateTime(2025, 1, 8), typeofExpense: ExpenseType.travel),
  Expense(title: 'Cinema Ticket', amount: 8.00, date: DateTime(2025, 1, 6), typeofExpense: ExpenseType.leisure),
  Expense(title: 'A4 Notebook Set', amount: 5.50, date: DateTime(2025, 1, 3), typeofExpense: ExpenseType.work),
];