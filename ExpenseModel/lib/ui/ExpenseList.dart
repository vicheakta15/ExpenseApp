import 'package:flutter/material.dart';
import '../model/Expense.dart';

class ExpenseList extends StatelessWidget {
  const ExpenseList({
    super.key,
    required this.expenses,
    required this.removeExpense,
  });

  final List<Expense> expenses;
  final Function(int, DismissDirection) removeExpense;

  @override
  Widget build(BuildContext context) {
    if (expenses.isEmpty) {
      return const Center(
        child: Text(
          'No expenses found',
          style: TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.bold),
        ),
      );
    }

    return ListView.builder(
      itemCount: expenses.length,
      itemBuilder: (_, index) {
        final expense = expenses[index];
        return Dismissible(
          key: ValueKey(expense.id),
          onDismissed: (direction) => removeExpense(index, direction),
          background: Container(
            color: Colors.red,
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 20),
            child: const Icon(Icons.delete, color: Colors.white),
          ),
          child: Card(
            margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
            child: ListTile(
              title: Text(expense.title, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('\$${expense.amount.toStringAsFixed(2)}'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(expense.expenseType.iconData),
                  const SizedBox(width: 10),
                  Text(
                    '${expense.date.year}-${expense.date.month.toString().padLeft(2, '0')}-${expense.date.day.toString().padLeft(2, '0')}',
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}